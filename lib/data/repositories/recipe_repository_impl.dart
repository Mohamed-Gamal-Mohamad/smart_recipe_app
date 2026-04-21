import 'package:smart_recipe_app/data/datasources/favorite_local_data_source.dart';
import 'package:smart_recipe_app/data/datasources/recipe_remote_data_source.dart';
import 'package:smart_recipe_app/data/models/recipe_model.dart';
import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/features/recipes/domain/repositories/recipe_repository.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  const RecipeRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  final RecipeRemoteDataSource remoteDataSource;
  final FavoriteLocalDataSource localDataSource;

  @override
  Future<void> addFavorite(Recipe recipe) async {
    final model = RecipeModel(
      id: recipe.id,
      title: recipe.title,
      image: recipe.image,
      category: recipe.category,
      area: recipe.area,
      instructions: recipe.instructions,
      ingredients: recipe.ingredients,
    );
    await localDataSource.addFavorite(model);
  }

  @override
  Future<List<Recipe>> getFavorites() async {
    return localDataSource.getFavorites();
  }

  @override
  Future<List<Recipe>> getRecipes() async {
    return remoteDataSource.getRecipes();
  }

  @override
  Future<void> removeFavorite(String id) async {
    await localDataSource.removeFavorite(id);
  }
}
