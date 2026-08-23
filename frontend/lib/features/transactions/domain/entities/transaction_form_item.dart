import 'package:dart_mappable/dart_mappable.dart';

part 'transaction_form_item.mapper.dart';

@MappableClass()
class TransactionFormItem with TransactionFormItemMappable {
  final int? productId;
  final String productName;
  final int currentStock;
  final int quantity;
  final int newBalance;

  const TransactionFormItem({
    this.productId,
    this.productName = '',
    this.currentStock = 0,
    this.quantity = 0,
    this.newBalance = 0,
  });
}
