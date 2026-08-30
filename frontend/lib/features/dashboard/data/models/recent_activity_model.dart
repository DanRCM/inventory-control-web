import 'package:dart_mappable/dart_mappable.dart';

import '../../../transactions/domain/entities/transaction.dart';
import '../../domain/entities/recent_activity.dart';

part 'recent_activity_model.mapper.dart';

@MappableClass(caseStyle: CaseStyle.snakeCase)
class RecentActivityModel with RecentActivityModelMappable {
  final String productoNombre;
  final String tipoMovimiento;
  final int cantidad;
  final String? responsable;
  final String fecha;

  RecentActivityModel({
    required this.productoNombre,
    required this.tipoMovimiento,
    required this.cantidad,
    this.responsable,
    required this.fecha,
  });

  RecentActivity toEntity() {
    final type = tipoMovimiento == 'INGRESO'
        ? TransactionType.income
        : (tipoMovimiento == 'SALIDA'
              ? TransactionType.out
              : TransactionType.adjust);

    final sign = type == TransactionType.income
        ? '+'
        : (type == TransactionType.out ? '-' : '');

    return RecentActivity(
      productName: productoNombre,
      type: type,
      quantity: '$sign$cantidad',
      userName: responsable ?? 'Sistema',
      timeAgo: _formatDate(fecha),
    );
  }

  static String _formatDate(String dateStr) {
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'hace ${diff.inHours} horas';
    return 'hace ${diff.inDays} días';
  }
}
