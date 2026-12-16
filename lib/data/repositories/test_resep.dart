import '../../models/data_resep.dart';

abstract class ResepRepository {
  Future<List<Resep>> getResep();
  Future<void> addResep(Resep resep);
  Future<void> updateResep(Resep resep);
  Future<void> deleteResep(String id);
}
