import 'package:inventory_pro/core/network/api_client.dart';

import '../domain/entities/recent_activity.dart';
import 'models/recent_activity_model.dart';

class DashboardRepository {
  final ApiClient _apiClient;

  DashboardRepository(this._apiClient);

  Future<List<RecentActivity>> getRecentActivity() async {
    final response = await _apiClient.get('dashboard/actividad');
    final List<dynamic> data = response.data['data'];

    return data
        .map((json) => RecentActivityModelMapper.fromMap(json).toEntity())
        .toList();
  }
}
