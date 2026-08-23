import '../../../catalog/domain/entities/product.dart';

abstract class TransactionsEvent {
  const TransactionsEvent();
}

class ChangeTransactionType extends TransactionsEvent {
  final String type;
  const ChangeTransactionType(this.type);
}

class ChangeReferenceNumber extends TransactionsEvent {
  final String reference;
  const ChangeReferenceNumber(this.reference);
}

class AddItemRow extends TransactionsEvent {}

class RemoveItemRow extends TransactionsEvent {
  final int index;
  const RemoveItemRow(this.index);
}

class UpdateItemQuantity extends TransactionsEvent {
  final int index;
  final int quantity;
  const UpdateItemQuantity(this.index, this.quantity);
}

class SelectProduct extends TransactionsEvent {
  final int index;
  final Product product;
  const SelectProduct(this.index, this.product);
}

class SubmitTransaction extends TransactionsEvent {
  final String responsible;
  const SubmitTransaction(this.responsible);
}
