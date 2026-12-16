import '../../models/data_resep.dart';
import '../database/penyimpanan_data_resep.dart';
import 'test_resep.dart';

class ResepRepositoryImpl implements ResepRepository {
  ResepRepositoryImpl(this._dataSource);

  final ResepLocalDataSource _dataSource;

  @override
  Future<List<Resep>> getResep() => _dataSource.getResep();

  @override
  Future<void> addResep(Resep resep) async {
    final daftarResep = await getResep();
    daftarResep.add(resep);
    await _dataSource.saveResep(daftarResep);
  }

  @override
  Future<void> updateResep(Resep resep) async {
    final daftarResep = await getResep();
    final index = daftarResep.indexWhere((item) => item.id == resep.id);
    if (index == -1) throw Exception('Resep tidak ditemukan.');
    daftarResep[index] = resep;
    await _dataSource.saveResep(daftarResep);
  }

  @override
  Future<void> deleteResep(String id) async {
    final daftarResep = await getResep();
    daftarResep.removeWhere((item) => item.id == id);
    await _dataSource.saveResep(daftarResep);
  }
}
