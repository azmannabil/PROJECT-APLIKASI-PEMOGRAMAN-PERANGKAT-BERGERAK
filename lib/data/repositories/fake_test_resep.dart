import '../../models/data_resep.dart';
import 'test_resep.dart';

class FakeRecipeRepository implements RecipeRepository {
  FakeRecipeRepository([List<Recipe>? initial])
      : _recipes = List<Recipe>.from(initial ?? []);

  final List<Recipe> _recipes;

  @override
  Future<List<Recipe>> getRecipes() async => List.unmodifiable(_recipes);

  @override
  Future<void> addRecipe(Recipe recipe) async => _recipes.add(recipe);

  @override
  Future<void> updateRecipe(Recipe recipe) async {
    final index = _recipes.indexWhere((item) => item.id == recipe.id);
    if (index == -1) throw Exception('Resep tidak ditemukan.');
    _recipes[index] = recipe;
  }

  @override
  Future<void> deleteRecipe(String id) async =>
      _recipes.removeWhere((item) => item.id == id);
}
