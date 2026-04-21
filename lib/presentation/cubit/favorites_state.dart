import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';

class FavoritesState {
  const FavoritesState({
    this.isLoading = false,
    this.favorites = const [],
    this.errorMessage,
  });

  final bool isLoading;
  final List<Recipe> favorites;
  final String? errorMessage;

  FavoritesState copyWith({
    bool? isLoading,
    List<Recipe>? favorites,
    String? errorMessage,
    bool clearError = false,
  }) {
    return FavoritesState(
      isLoading: isLoading ?? this.isLoading,
      favorites: favorites ?? this.favorites,
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
    );
  }
}
