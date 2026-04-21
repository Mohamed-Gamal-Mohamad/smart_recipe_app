import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class AddFavorite {
  const AddFavorite(this.repository);

  final RecipeRepository repository;

  Future<void> call(Recipe recipe) => repository.addFavorite(recipe);
}
