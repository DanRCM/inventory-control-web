import 'package:inventory_pro/core/network/api_client.dart';

import '../domain/entities/product.dart';
import 'models/product_model.dart';

class CatalogRepository {
  final ApiClient _apiClient;

  CatalogRepository(this._apiClient);

  Future<List<Product>> getCatalog() async {
    final response = await _apiClient.get('catalogo');
    final List<dynamic> data = response.data['data'];
    return data
        .map((json) => ProductModelMapper.fromMap(json).toEntity())
        .toList();
  }

  Future<void> addProduct(Product product) async {
    await _apiClient.post(
      'catalogo',
      data: ProductModel.fromEntity(product).toMap(),
    );
  }

  Future<void> updateProduct(Product product) async {
    await _apiClient.put(
      'catalogo',
      data: ProductModel.fromEntity(product).toMap(),
    );
  }

  Future<void> deleteProduct(int id) async {
    await _apiClient.delete('catalogo', queryParameters: {'id': id});
  }
}
