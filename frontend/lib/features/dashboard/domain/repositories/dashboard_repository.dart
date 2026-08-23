import '../../domain/entities/recent_activity.dart';

abstract class DashboardRepository {
  Future<List<RecentActivity>> getRecentActivity();
}
