import 'package:inventory_pro/core/network/api_client.dart';
import '../../domain/entities/transaction.dart';
import '../../domain/repositories/transactions_repository.dart';
import '../models/transaction_model.dart';

class TransactionsRepositoryImpl implements TransactionsRepository {
  final ApiClient _apiClient;

  TransactionsRepositoryImpl(this._apiClient);

  @override
  Future<void> registerSale(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await _apiClient.post('ventas', data: model.toMap());
  }

  @override
  Future<void> registerIncome(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await _apiClient.post('ingresos', data: model.toMap());
  }
}
