import 'package:smart_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class RemoveFavorite {
  const RemoveFavorite(this.repository);

  final RecipeRepository repository;

  Future<void> call(String id) => repository.removeFavorite(id);
}
