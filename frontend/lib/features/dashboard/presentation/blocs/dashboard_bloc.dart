import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/presentation/blocs/blocs.dart';
import '../../data/dashboard_repository.dart';
import 'blocs.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  final CatalogBloc _catalogBloc;
  final DashboardRepository _dashboardRepository;
  late final StreamSubscription _catalogSubscription;

  DashboardBloc(this._catalogBloc, this._dashboardRepository)
    : super(const DashboardState()) {
    on<LoadDashboardData>(_onLoadDashboardData);

    // Escuchar cambios en la lista de productos real para actualizar el dashboard
    _catalogSubscription = _catalogBloc.stream
        .map((state) => state.products)
        .distinct()
        .listen((_) => add(LoadDashboardData()));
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

      emit(
        state.copyWith(
          isLoading: false,
          totalItems: totalItems,
          lowStockAlerts: lowStockAlerts,
          totalValue: totalValue,
          recentActivities: recentActivities,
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
