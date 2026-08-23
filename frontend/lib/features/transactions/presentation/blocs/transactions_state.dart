import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/transaction_form_item.dart';

part 'transactions_state.mapper.dart';

@MappableClass()
class TransactionsState with TransactionsStateMappable {
  const TransactionsState({
    this.isLoading = false,
    this.transactionType = 'in',
    this.referenceNumber = '',
    this.items = const [],
    this.errorMessage,
  });

  final bool isLoading;
  final String transactionType;
  final String referenceNumber;
  final List<TransactionFormItem> items;
  final String? errorMessage;
}
