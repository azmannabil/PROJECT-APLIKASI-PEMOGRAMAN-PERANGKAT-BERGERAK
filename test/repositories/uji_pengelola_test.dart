import 'package:flutter_test/flutter_test.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/data/repositories/fake_test_resep.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/models/data_resep.dart';

void main() {
  late FakeResepRepository repository;

  Resep sample({String id = '1', String name = 'Nasi Goreng'}) => Resep(
        id: id,
        name: name,
        category: 'Makanan utama',
        ingredients: 'Nasi, telur',
        instructions: 'Goreng semua bahan',
      );

  setUp(() => repository = FakeResepRepository());

  test('menambahkan dan membaca resep', () async {
    await repository.addResep(sample());
    final result = await repository.getResep();
    expect(result, hasLength(1));
    expect(result.first.name, 'Nasi Goreng');
  });

  test('mengubah resep', () async {
    await repository.addResep(sample());
    await repository.updateResep(sample(name: 'Nasi Goreng Spesial'));
    expect((await repository.getResep()).first.name, 'Nasi Goreng Spesial');
  });

  test('menghapus resep', () async {
    await repository.addResep(sample());
    await repository.deleteResep('1');
    expect(await repository.getResep(), isEmpty);
  });
}
