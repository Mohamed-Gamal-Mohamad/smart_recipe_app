import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/add_favorite.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/get_favorites.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/remove_favorite.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  FavoritesCubit({
    required this.getFavorites,
    required this.addFavorite,
    required this.removeFavorite,
  }) : super(const FavoritesState());

  final GetFavorites getFavorites;
  final AddFavorite addFavorite;
  final RemoveFavorite removeFavorite;

  Future<void> loadFavorites() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final favorites = await getFavorites();
      emit(state.copyWith(isLoading: false, favorites: favorites, clearError: true));
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load favorites.',
        ),
      );
    }
  }

  Future<void> addToFavorites(Recipe recipe) async {
    try {
      await addFavorite(recipe);
      await loadFavorites();
    } catch (_) {
      emit(state.copyWith(errorMessage: 'Could not save favorite.'));
    }
  }

  Future<void> deleteFavorite(String id) async {
    try {
      await removeFavorite(id);
      await loadFavorites();
    } catch (_) {
      emit(state.copyWith(errorMessage: 'Could not remove favorite.'));
    }
  }

  bool isFavorite(String id) {
    return state.favorites.any((recipe) => recipe.id == id);
  }
}
