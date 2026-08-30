import 'package:inventory_pro/core/network/api_client.dart';

import '../domain/entities/kardex_entry.dart';
import 'models/kardex_entry_model.dart';

class KardexRepository {
  final ApiClient _apiClient;

  KardexRepository(this._apiClient);

  Future<List<KardexEntry>> getKardex(int productId) async {
    final response = await _apiClient.get(
      'kardex',
      queryParameters: {'producto_id': productId},
    );
    final List<dynamic> data = response.data['data'];
    return data
        .map((json) => KardexEntryModelMapper.fromMap(json).toEntity())
        .toList();
  }
}
