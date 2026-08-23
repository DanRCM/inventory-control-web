import 'package:dart_mappable/dart_mappable.dart';

part 'transaction_detail.mapper.dart';

@MappableClass()
class TransactionDetail with TransactionDetailMappable {
  final int id;
  final int transactionId;
  final int productId;
  final int quantity;

  TransactionDetail({
    required this.id,
    required this.transactionId,
    required this.productId,
    required this.quantity,
  });
}
