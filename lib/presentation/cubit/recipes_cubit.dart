import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/get_recipes.dart';
import 'package:smart_recipe_app/presentation/cubit/recipes_state.dart';

class RecipesCubit extends Cubit<RecipesState> {
  RecipesCubit({required this.getRecipes}) : super(const RecipesState());

  final GetRecipes getRecipes;

  Future<void> loadRecipes() async {
    emit(state.copyWith(isLoading: true, clearError: true));
    try {
      final recipes = await getRecipes();
      emit(state.copyWith(isLoading: false, recipes: recipes, clearError: true));
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Failed to load recipes. Please try again.',
        ),
      );
    }
  }

  void toggleViewMode() {
    final nextMode = state.viewMode == RecipesViewMode.grid
        ? RecipesViewMode.list
        : RecipesViewMode.grid;
    emit(state.copyWith(viewMode: nextMode));
  }
}
