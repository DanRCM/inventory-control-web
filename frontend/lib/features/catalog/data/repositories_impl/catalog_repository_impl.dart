import 'package:inventory_pro/core/network/api_client.dart';

import '../../domain/entities/product.dart';
import '../../domain/repositories/catalog_repository.dart';
import '../models/product_model.dart';

class CatalogRepositoryImpl implements CatalogRepository {
  final ApiClient _apiClient;

  CatalogRepositoryImpl(this._apiClient);

  @override
  Future<List<Product>> getCatalog() async {
    final response = await _apiClient.get('catalogo');
    final List<dynamic> data = response.data['data'];
    return data
        .map((json) => ProductModelMapper.fromMap(json).toEntity())
        .toList();
  }

  @override
  Future<void> addProduct(Product product) async {
    await _apiClient.post(
      'catalogo',
      data: ProductModel.fromEntity(product).toMap(),
    );
  }

  @override
  Future<void> updateProduct(Product product) async {
    await _apiClient.put(
      'catalogo',
      data: ProductModel.fromEntity(product).toMap(),
    );
  }

  @override
  Future<void> deleteProduct(int id) async {
    await _apiClient.delete('catalogo', queryParameters: {'id': id});
  }
}
