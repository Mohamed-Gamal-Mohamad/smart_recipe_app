import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';

abstract class RecipeRepository {
  Future<List<Recipe>> getRecipes();
  Future<List<Recipe>> getFavorites();
  Future<void> addFavorite(Recipe recipe);
  Future<void> removeFavorite(String id);
}
