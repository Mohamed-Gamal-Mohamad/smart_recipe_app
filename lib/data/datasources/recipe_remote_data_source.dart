import 'package:dio/dio.dart';
import 'package:smart_recipe_app/data/models/recipe_model.dart';

class RecipeRemoteDataSource {
  const RecipeRemoteDataSource(this.dio);

  final Dio dio;

  Future<List<RecipeModel>> getRecipes() async {
    final response = await dio.get('/search.php?s=chicken');
    final meals = response.data['meals'] as List<dynamic>? ?? [];
    return meals
        .map((meal) => RecipeModel.fromJson(meal as Map<String, dynamic>))
        .toList();
  }
}
