import 'package:flutter_test/flutter_test.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/data/repositories/fake_test_resep.dart';
import 'package:project_aplikasi_pemograman_perangkat_bergerak/models/data_resep.dart';

void main() {
  late FakeRecipeRepository repository;

  Recipe sample({String id = '1', String name = 'Nasi Goreng'}) => Recipe(
        id: id,
        name: name,
        category: 'Makanan utama',
        ingredients: 'Nasi, telur',
        instructions: 'Goreng semua bahan',
      );

  setUp(() => repository = FakeRecipeRepository());

  test('menambahkan dan membaca resep', () async {
    await repository.addRecipe(sample());
    final result = await repository.getRecipes();
    expect(result, hasLength(1));
    expect(result.first.name, 'Nasi Goreng');
  });

  test('mengubah resep', () async {
    await repository.addRecipe(sample());
    await repository.updateRecipe(sample(name: 'Nasi Goreng Spesial'));
    expect((await repository.getRecipes()).first.name, 'Nasi Goreng Spesial');
  });

  test('menghapus resep', () async {
    await repository.addRecipe(sample());
    await repository.deleteRecipe('1');
    expect(await repository.getRecipes(), isEmpty);
  });
}
