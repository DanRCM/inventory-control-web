import 'package:dart_mappable/dart_mappable.dart';

import '../../../transactions/data/models/transaction_model.dart';
import '../../domain/entities/kardex_entry.dart';

part 'kardex_entry_model.mapper.dart';

@MappableClass()
class KardexEntryModel with KardexEntryModelMappable {
  @MappableField(key: 'fecha')
  final DateTime dateTime;

  @MappableField(key: 'tipo_movimiento')
  final TransactionTypeModel type;

  @MappableField(key: 'responsable')
  final String user;

  @MappableField(key: 'cantidad')
  final int quantity;

  KardexEntryModel({
    required this.dateTime,
    required this.type,
    required this.user,
    required this.quantity,
  });

  KardexEntry toEntity() {
    return KardexEntry(
      dateTime: dateTime,
      type: type.toEntity(),
      user: user,
      quantity: quantity,
    );
  }
}
