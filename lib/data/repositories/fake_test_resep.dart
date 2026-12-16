import '../../models/data_resep.dart';
import 'test_resep.dart';

class FakeResepRepository implements ResepRepository {
  FakeResepRepository([List<Resep>? initial])
      : _resep = List<Resep>.from(initial ?? []);

  final List<Resep> _resep;

  @override
  Future<List<Resep>> getResep() async => List.unmodifiable(_resep);

  @override
  Future<void> addResep(Resep resep) async => _resep.add(resep);

  @override
  Future<void> updateResep(Resep resep) async {
    final index = _resep.indexWhere((item) => item.id == resep.id);
    if (index == -1) throw Exception('Resep tidak ditemukan.');
    _resep[index] = resep;
  }

  @override
  Future<void> deleteResep(String id) async =>
      _resep.removeWhere((item) => item.id == id);
}
