import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class GetFavorites {
  const GetFavorites(this.repository);

  final RecipeRepository repository;

  Future<List<Recipe>> call() => repository.getFavorites();
}
