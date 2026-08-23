import 'package:dart_mappable/dart_mappable.dart';
import '../../domain/entities/transaction.dart';

part 'transaction_model.mapper.dart';

@MappableClass()
class TransactionModel with TransactionModelMappable {
  final int? id;
  
  @MappableField(key: 'fecha')
  final DateTime? dateTime;
  
  @MappableField(key: 'tipo_movimiento')
  final TransactionTypeModel type;
  
  @MappableField(key: 'responsable')
  final String owner;
  
  final List<TransactionItemModel>? items;

  TransactionModel({
    this.id,
    this.dateTime,
    required this.type,
    required this.owner,
    this.items,
  });

  Transaction toEntity() {
    return Transaction(
      id: id,
      dateTime: dateTime,
      type: type.toEntity(),
      owner: owner,
      items: items?.map((e) => e.toEntity()).toList(),
    );
  }

  static TransactionModel fromEntity(Transaction transaction) {
    return TransactionModel(
      id: transaction.id,
      dateTime: transaction.dateTime,
      type: TransactionTypeModel.fromEntity(transaction.type),
      owner: transaction.owner,
      items: transaction.items?.map((e) => TransactionItemModel.fromEntity(e)).toList(),
    );
  }
}

@MappableEnum()
enum TransactionTypeModel { 
  @MappableValue('INGRESO') income, 
  @MappableValue('SALIDA') out, 
  @MappableValue('AJUSTE') adjust;

  TransactionType toEntity() {
    return switch (this) {
      TransactionTypeModel.income => TransactionType.income,
      TransactionTypeModel.out => TransactionType.out,
      TransactionTypeModel.adjust => TransactionType.adjust,
    };
  }

  static TransactionTypeModel fromEntity(TransactionType type) {
    return switch (type) {
      TransactionType.income => TransactionTypeModel.income,
      TransactionType.out => TransactionTypeModel.out,
      TransactionType.adjust => TransactionTypeModel.adjust,
    };
  }
}

@MappableClass()
class TransactionItemModel with TransactionItemModelMappable {
  @MappableField(key: 'producto_id')
  final int productId;
  
  @MappableField(key: 'cantidad')
  final int quantity;

  TransactionItemModel({
    required this.productId,
    required this.quantity,
  });

  TransactionItem toEntity() {
    return TransactionItem(
      productId: productId,
      quantity: quantity,
    );
  }

  static TransactionItemModel fromEntity(TransactionItem item) {
    return TransactionItemModel(
      productId: item.productId,
      quantity: item.quantity,
    );
  }
}
