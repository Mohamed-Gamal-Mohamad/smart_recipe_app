import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';

enum RecipesViewMode { grid, list }

class RecipesState {
  const RecipesState({
    this.isLoading = false,
    this.recipes = const [],
    this.errorMessage,
    this.viewMode = RecipesViewMode.grid,
  });

  final bool isLoading;
  final List<Recipe> recipes;
  final String? errorMessage;
  final RecipesViewMode viewMode;

  RecipesState copyWith({
    bool? isLoading,
    List<Recipe>? recipes,
    String? errorMessage,
    bool clearError = false,
    RecipesViewMode? viewMode,
  }) {
    return RecipesState(
      isLoading: isLoading ?? this.isLoading,
      recipes: recipes ?? this.recipes,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      viewMode: viewMode ?? this.viewMode,
    );
  }
}
