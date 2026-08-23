import '../entities/transaction.dart';

abstract class TransactionsRepository {
  Future<void> registerSale(Transaction transaction);
  Future<void> registerIncome(Transaction transaction);
}
