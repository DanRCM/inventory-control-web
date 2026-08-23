import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/catalog_repository.dart';
import 'catalog_event.dart';
import 'catalog_state.dart';

class CatalogBloc extends Bloc<CatalogEvent, CatalogState> {
  final CatalogRepository _repository;

  CatalogBloc(this._repository) : super(const CatalogState()) {
    on<LoadCatalog>(_onLoadCatalog);
    on<FilterByCategory>(_onFilterByCategory);
    on<FilterByStockStatus>(_onFilterByStockStatus);
    on<SearchProducts>(_onSearchProducts);
    on<AddProduct>(_onAddProduct);
    on<UpdateProduct>(_onUpdateProduct);
    on<DeleteProduct>(_onDeleteProduct);
  }

  Future<void> _onAddProduct(
    AddProduct event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _repository.addProduct(event.product);
      add(const LoadCatalog());
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onUpdateProduct(
    UpdateProduct event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _repository.updateProduct(event.product);
      add(const LoadCatalog());
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onDeleteProduct(
    DeleteProduct event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      await _repository.deleteProduct(event.id);
      add(const LoadCatalog());
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  Future<void> _onLoadCatalog(
    LoadCatalog event,
    Emitter<CatalogState> emit,
  ) async {
    emit(state.copyWith(isLoading: true));
    try {
      final products = await _repository.getCatalog();
      final newState = state.copyWith(isLoading: false, products: products);
      emit(_applyFilters(newState));
    } catch (e) {
      emit(state.copyWith(isLoading: false));
    }
  }

  void _onFilterByCategory(FilterByCategory event, Emitter<CatalogState> emit) {
    emit(_applyFilters(state.copyWith(selectedCategory: event.category)));
  }

  void _onFilterByStockStatus(
    FilterByStockStatus event,
    Emitter<CatalogState> emit,
  ) {
    emit(_applyFilters(state.copyWith(selectedStockStatus: event.status)));
  }

  void _onSearchProducts(SearchProducts event, Emitter<CatalogState> emit) {
    emit(_applyFilters(state.copyWith(searchQuery: event.query)));
  }

  CatalogState _applyFilters(CatalogState state) {
    var filtered = state.products;

    // Filter by Search Query
    if (state.searchQuery.isNotEmpty) {
      final query = state.searchQuery.toLowerCase();
      filtered = filtered
          .where(
            (p) =>
                p.name.toLowerCase().contains(query) ||
                p.code.toLowerCase().contains(query),
          )
          .toList();
    }

    // Filter by Category
    if (state.selectedCategory != null) {
      filtered = filtered
          .where((p) => p.category == state.selectedCategory)
          .toList();
    }

    // Filter by Stock Status
    if (state.selectedStockStatus != null) {
      filtered = filtered.where((p) {
        return switch (state.selectedStockStatus) {
          'ok' => p.quantity >= 20,
          'low' => p.quantity > 0 && p.quantity < 20,
          'out' => p.quantity <= 0,
          _ => true,
        };
      }).toList();
    }

    return state.copyWith(filteredProducts: filtered);
  }
}
