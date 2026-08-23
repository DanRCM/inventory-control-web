import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/presentation/blocs/blocs.dart';
import '../../domain/repositories/dashboard_repository.dart';
import 'blocs.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final CatalogBloc _catalogBloc;
  final DashboardRepository _dashboardRepository;
  late final StreamSubscription _catalogSubscription;

  DashboardBloc(this._catalogBloc, this._dashboardRepository)
    : super(const DashboardState()) {
    on<LoadDashboardData>(_onLoadDashboardData);

    // Escuchar cambios en el catálogo para actualizar el dashboard automáticamente
    _catalogSubscription = _catalogBloc.stream.listen((catalogState) {
      if (!catalogState.isLoading) {
        add(LoadDashboardData());
      }
    });
  }

  Future<void> _onLoadDashboardData(
    LoadDashboardData event,
    Emitter<DashboardState> emit,
  ) async {
    final catalogState = _catalogBloc.state;
    final products = catalogState.products;

    final totalItems = products.length;
    final lowStockAlerts = products.where((p) => p.quantity < 20).length;
    final totalValue = products.fold(
      0.0,
      (sum, p) => sum + (p.quantity * p.price),
    );

    try {
      final recentActivities = await _dashboardRepository.getRecentActivity();

      // Simular tendencias semanales basadas en los datos si no hay un endpoint específico
      final weeklyTrends = [0.4, 0.6, 0.8, 0.5, 0.9, 0.3, 0.2];

      emit(
        state.copyWith(
          isLoading: false,
          totalItems: totalItems,
          lowStockAlerts: lowStockAlerts,
          totalValue: totalValue,
          recentActivities: recentActivities,
          weeklyTrends: weeklyTrends,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          isLoading: false,
          totalItems: totalItems,
          lowStockAlerts: lowStockAlerts,
          totalValue: totalValue,
        ),
      );
    }
  }

  @override
  Future<void> close() {
    _catalogSubscription.cancel();
    return super.close();
  }
}
