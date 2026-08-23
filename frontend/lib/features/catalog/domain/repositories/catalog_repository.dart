import '../entities/product.dart';

abstract class CatalogRepository {
  Future<List<Product>> getCatalog();
  Future<void> addProduct(Product product);
  Future<void> updateProduct(Product product);
  Future<void> deleteProduct(int id);
}
