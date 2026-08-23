import 'package:inventory_pro/core/network/api_client.dart';

import '../../../transactions/domain/entities/transaction.dart';
import '../../domain/entities/recent_activity.dart';
import '../../domain/repositories/dashboard_repository.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  final ApiClient _apiClient;

  DashboardRepositoryImpl(this._apiClient);

  @override
  Future<List<RecentActivity>> getRecentActivity() async {
    final response = await _apiClient.get('dashboard/actividad');
    final List<dynamic> data = response.data['data'];

    return data.map((json) {
      final typeStr = json['tipo_movimiento'];
      final type = typeStr == 'INGRESO'
          ? TransactionType.income
          : (typeStr == 'SALIDA'
                ? TransactionType.out
                : TransactionType.adjust);

      final qty = json['cantidad'];
      final sign = type == TransactionType.income
          ? '+'
          : (type == TransactionType.out ? '-' : '');

      return RecentActivity(
        productName: json['producto_nombre'],
        type: type,
        quantity: '$sign$qty',
        userName: json['responsable'] ?? 'Sistema',
        timeAgo: _formatDate(json['fecha']),
      );
    }).toList();
  }

  String _formatDate(String dateStr) {
    // Implementación simple de "hace X tiempo"
    final date = DateTime.parse(dateStr);
    final now = DateTime.now();
    final diff = now.difference(date);

    if (diff.inMinutes < 60) return 'hace ${diff.inMinutes} min';
    if (diff.inHours < 24) return 'hace ${diff.inHours} horas';
    return 'hace ${diff.inDays} días';
  }
}
