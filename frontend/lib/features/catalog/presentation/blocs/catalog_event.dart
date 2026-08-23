import '../../domain/entities/product.dart';

sealed class CatalogEvent {
  const CatalogEvent();
}

class LoadCatalog extends CatalogEvent {
  const LoadCatalog();
}

class FilterByCategory extends CatalogEvent {
  final String? category;
  const FilterByCategory(this.category);
}

class FilterByStockStatus extends CatalogEvent {
  final String? status;
  const FilterByStockStatus(this.status);
}

class SearchProducts extends CatalogEvent {
  final String query;
  const SearchProducts(this.query);
}

class AddProduct extends CatalogEvent {
  final Product product;
  const AddProduct(this.product);
}

class UpdateProduct extends CatalogEvent {
  final Product product;
  const UpdateProduct(this.product);
}

class DeleteProduct extends CatalogEvent {
  final int id;
  const DeleteProduct(this.id);
}
