import 'package:inventory_pro/core/network/api_client.dart';
import '../domain/entities/transaction.dart';
import 'models/transaction_model.dart';

class TransactionsRepository {
  final ApiClient _apiClient;

  TransactionsRepository(this._apiClient);

  Future<void> registerSale(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await _apiClient.post('ventas', data: model.toMap());
  }

  Future<void> registerIncome(Transaction transaction) async {
    final model = TransactionModel.fromEntity(transaction);
    await _apiClient.post('ingresos', data: model.toMap());
  }
}
