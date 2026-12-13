import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../../models/data_resep.dart';

class RecipeLocalDataSource {
  static const _storageKey = 'resepku_recipes';

  Future<List<Recipe>> getRecipes() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_storageKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded
        .map((item) => Recipe.fromMap(Map<String, dynamic>.from(item as Map)))
        .toList();
  }

  Future<void> saveRecipes(List<Recipe> recipes) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = jsonEncode(recipes.map((recipe) => recipe.toMap()).toList());
    await prefs.setString(_storageKey, raw);
  }
}
