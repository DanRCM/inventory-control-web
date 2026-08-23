import 'package:dart_mappable/dart_mappable.dart';

part 'transaction.mapper.dart';

@MappableClass()
class Transaction with TransactionMappable {
  final int? id;
  final DateTime? dateTime;
  final TransactionType type;
  final String owner;
  final List<TransactionItem>? items;

  Transaction({
    this.id,
    this.dateTime,
    required this.type,
    required this.owner,
    this.items,
  });
}

enum TransactionType { income, out, adjust }

@MappableClass()
class TransactionItem with TransactionItemMappable {
  final int productId;
  final int quantity;

  TransactionItem({
    required this.productId,
    required this.quantity,
  });
}
