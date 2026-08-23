import 'package:dart_mappable/dart_mappable.dart';

import '../../../transactions/domain/entities/transaction.dart';

part 'kardex_entry.mapper.dart';

@MappableClass()
class KardexEntry with KardexEntryMappable {
  final DateTime dateTime;
  final TransactionType type;
  final String user;
  final int quantity;

  KardexEntry({
    required this.dateTime,
    required this.type,
    required this.user,
    required this.quantity,
  });
}
