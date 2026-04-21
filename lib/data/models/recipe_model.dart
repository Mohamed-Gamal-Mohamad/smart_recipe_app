import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';

class RecipeModel extends Recipe {
  const RecipeModel({
    required super.id,
    required super.title,
    required super.image,
    required super.category,
    required super.area,
    required super.instructions,
    required super.ingredients,
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json) {
    final ingredients = <String>[];
    for (var i = 1; i <= 20; i++) {
      final ingredient = (json['strIngredient$i'] as String?)?.trim() ?? '';
      final measure = (json['strMeasure$i'] as String?)?.trim() ?? '';
      if (ingredient.isNotEmpty) {
        ingredients.add('$ingredient ${measure.trim()}'.trim());
      }
    }

    return RecipeModel(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      image: json['strMealThumb'] ?? '',
      category: json['strCategory'] ?? 'Unknown',
      area: json['strArea'] ?? 'Unknown',
      instructions: json['strInstructions'] ?? '',
      ingredients: ingredients,
    );
  }

  Map<String, dynamic> toFavoriteMap() {
    return {'id': id, 'title': title, 'image': image, 'category': category};
  }

  factory RecipeModel.fromFavoriteMap(Map<String, dynamic> map) {
    return RecipeModel(
      id: map['id'] as String,
      title: map['title'] as String? ?? '',
      image: map['image'] as String? ?? '',
      category: map['category'] as String? ?? '',
      area: 'Unknown',
      instructions: '',
      ingredients: const [],
    );
  }
}
