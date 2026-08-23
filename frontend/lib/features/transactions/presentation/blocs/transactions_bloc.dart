import 'package:dio/dio.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/transaction.dart';
import '../../domain/entities/transaction_form_item.dart';
import '../../domain/repositories/transactions_repository.dart';
import 'transactions_event.dart';
import 'transactions_state.dart';

class TransactionsBloc extends Bloc<TransactionsEvent, TransactionsState> {
  final TransactionsRepository _repository;

  TransactionsBloc(this._repository) : super(const TransactionsState()) {
    on<ChangeTransactionType>(_onChangeTransactionType);
    on<ChangeReferenceNumber>(
      (event, emit) => emit(state.copyWith(referenceNumber: event.reference)),
    );
    on<AddItemRow>(_onAddItemRow);
    on<RemoveItemRow>(_onRemoveItemRow);
    on<UpdateItemQuantity>(_onUpdateItemQuantity);
    on<SelectProduct>(_onSelectProduct);
    on<SubmitTransaction>(_onSubmitTransaction);
  }

  void _onChangeTransactionType(
    ChangeTransactionType event,
    Emitter<TransactionsState> emit,
  ) {
    emit(state.copyWith(transactionType: event.type));
    // Recalcular balances para todos los items
    final newItems = state.items
        .map((item) => _recalculateItem(item, event.type))
        .toList();
    emit(state.copyWith(items: newItems));
  }

  void _onAddItemRow(AddItemRow event, Emitter<TransactionsState> emit) {
    final newList = List<TransactionFormItem>.from(state.items)
      ..add(const TransactionFormItem());
    emit(state.copyWith(items: newList));
  }

  void _onRemoveItemRow(RemoveItemRow event, Emitter<TransactionsState> emit) {
    final newList = List<TransactionFormItem>.from(state.items)
      ..removeAt(event.index);
    emit(state.copyWith(items: newList));
  }

  void _onUpdateItemQuantity(
    UpdateItemQuantity event,
    Emitter<TransactionsState> emit,
  ) {
    final newList = List<TransactionFormItem>.from(state.items);
    final item = newList[event.index];
    newList[event.index] = _recalculateItem(
      item.copyWith(quantity: event.quantity),
      state.transactionType,
    );
    emit(state.copyWith(items: newList));
  }

  void _onSelectProduct(SelectProduct event, Emitter<TransactionsState> emit) {
    final newList = List<TransactionFormItem>.from(state.items);
    newList[event.index] = _recalculateItem(
      TransactionFormItem(
        productId: event.product.id,
        productName: event.product.name,
        currentStock: event.product.quantity,
        quantity: newList[event.index].quantity,
      ),
      state.transactionType,
    );
    emit(state.copyWith(items: newList));
  }

  TransactionFormItem _recalculateItem(TransactionFormItem item, String type) {
    final balance = type == 'in'
        ? item.currentStock + item.quantity
        : item.currentStock - item.quantity;
    return item.copyWith(newBalance: balance);
  }

  Future<void> _onSubmitTransaction(
    SubmitTransaction event,
    Emitter<TransactionsState> emit,
  ) async {
    if (state.items.isEmpty) return;

    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final transaction = Transaction(
        type: state.transactionType == 'in'
            ? TransactionType.income
            : TransactionType.out,
        owner: event.responsible,
        items: state.items
            .where((e) => e.productId != null)
            .map(
              (e) => TransactionItem(
                productId: e.productId!,
                quantity: e.quantity,
              ),
            )
            .toList(),
      );

      if (state.transactionType == 'in') {
        await _repository.registerIncome(transaction);
      } else {
        await _repository.registerSale(transaction);
      }

      emit(state.copyWith(isLoading: false, items: [], referenceNumber: ''));
    } on DioException catch (e) {
      final message =
          e.response?.data['message'] ?? 'Error de conexión con el servidor';
      emit(state.copyWith(isLoading: false, errorMessage: message));
    } catch (e) {
      emit(state.copyWith(isLoading: false, errorMessage: e.toString()));
    }
  }
}
