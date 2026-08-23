import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/recent_activity.dart';

part 'dashboard_state.mapper.dart';

@MappableClass()
class DashboardState with DashboardStateMappable {
  const DashboardState({
    this.isLoading = false,
    this.totalItems = 0,
    this.lowStockAlerts = 0,
    this.totalValue = 0.0,
    this.recentActivities = const [],
    this.weeklyTrends = const [],
  });

  final bool isLoading;
  final int totalItems;
  final int lowStockAlerts;
  final double totalValue;
  final List<RecentActivity> recentActivities;
  final List<double> weeklyTrends;
}
