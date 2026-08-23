import 'package:dart_mappable/dart_mappable.dart';

import '../../domain/entities/product.dart';

part 'catalog_state.mapper.dart';

@MappableClass()
class CatalogState with CatalogStateMappable {
  const CatalogState({
    this.isLoading = false,
    this.products = const [],
    this.filteredProducts = const [],
    this.selectedCategory,
    this.selectedStockStatus,
    this.searchQuery = '',
  });

  final bool isLoading;
  final List<Product> products;
  final List<Product> filteredProducts;
  final String? selectedCategory;
  final String? selectedStockStatus;
  final String searchQuery;

  List<String> get categories =>
      products.map((p) => p.category).toSet().toList()..sort();
}
