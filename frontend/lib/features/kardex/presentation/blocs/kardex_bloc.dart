import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/kardex_repository.dart';
import 'kardex_event.dart';
import 'kardex_state.dart';

class KardexBloc extends Bloc<KardexEvent, KardexState> {
  final KardexRepository _repository;

  KardexBloc(this._repository) : super(const KardexState()) {
    on<LoadKardexEntries>(_onLoadKardexEntries);
    on<FilterByProduct>(_onFilterByProduct);
    on<FilterByType>(_onFilterByType);
  }

  Future<void> _onLoadKardexEntries(
    LoadKardexEntries event,
    Emitter<KardexState> emit,
  ) async {
    if (state.selectedProductId == null) return;

    emit(state.copyWith(isLoading: true));
    try {
      final entries = await _repository.getKardex(state.selectedProductId!);
      final newState = state.copyWith(isLoading: false, entries: entries);
      emit(_applyFilters(newState));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onFilterByProduct(FilterByProduct event, Emitter<KardexState> emit) {
    emit(state.copyWith(selectedProductId: event.productId));
    add(LoadKardexEntries());
  }

  void _onFilterByType(FilterByType event, Emitter<KardexState> emit) {
    emit(_applyFilters(state.copyWith(selectedType: event.type ?? 'all')));
  }

  KardexState _applyFilters(KardexState state) {
    if (state.selectedType == 'all') {
      return state.copyWith(filteredEntries: List.from(state.entries));
    }

    final filtered = state.entries.where((entry) {
      if (state.selectedType == 'in') {
        return entry.type == .income;
      }
      if (state.selectedType == 'out') {
        return entry.type == .out;
      }
      return true;
    }).toList();

    return state.copyWith(filteredEntries: filtered);
  }
}
