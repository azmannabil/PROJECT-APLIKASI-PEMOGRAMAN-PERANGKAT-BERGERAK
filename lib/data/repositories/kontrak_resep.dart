import '../../models/data_resep.dart';
import '../database/penyimpanan_data_resep.dart';
import 'test_resep.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  RecipeRepositoryImpl(this._dataSource);

  final RecipeLocalDataSource _dataSource;

  @override
  Future<List<Recipe>> getRecipes() => _dataSource.getRecipes();

  @override
  Future<void> addRecipe(Recipe recipe) async {
    final recipes = await getRecipes();
    recipes.add(recipe);
    await _dataSource.saveRecipes(recipes);
  }

  @override
  Future<void> updateRecipe(Recipe recipe) async {
    final recipes = await getRecipes();
    final index = recipes.indexWhere((item) => item.id == recipe.id);
    if (index == -1) throw Exception('Resep tidak ditemukan.');
    recipes[index] = recipe;
    await _dataSource.saveRecipes(recipes);
  }

  @override
  Future<void> deleteRecipe(String id) async {
    final recipes = await getRecipes();
    recipes.removeWhere((item) => item.id == id);
    await _dataSource.saveRecipes(recipes);
  }
}
