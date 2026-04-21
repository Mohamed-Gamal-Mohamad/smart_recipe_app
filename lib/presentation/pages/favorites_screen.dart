import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_cubit.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_state.dart';
import 'package:smart_recipe_app/presentation/pages/details_screen.dart';
import 'package:smart_recipe_app/presentation/widgets/recipe_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.favorites.isEmpty) {
          return const Center(child: Text('No favorites yet.'));
        }

        return GridView.builder(
          padding: const EdgeInsets.all(12),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.72,
          ),
          itemCount: state.favorites.length,
          itemBuilder: (context, index) {
            final recipe = state.favorites[index];
            return RecipeCard(
              recipe: recipe,
              showCategory: false,
              isFavorite: true,
              onFavoritePressed: () {
                context.read<FavoritesCubit>().deleteFavorite(recipe.id);
              },
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => DetailsScreen(recipe: recipe)),
                );
              },
              onLongPress: () => context.read<FavoritesCubit>().deleteFavorite(recipe.id),
            );
          },
        );
      },
    );
  }
}
