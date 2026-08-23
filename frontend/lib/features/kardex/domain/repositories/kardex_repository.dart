import '../entities/kardex_entry.dart';

abstract class KardexRepository {
  Future<List<KardexEntry>> getKardex(int productId);
}
