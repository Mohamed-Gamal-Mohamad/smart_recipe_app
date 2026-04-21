import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_cubit.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_state.dart';
import 'package:smart_recipe_app/presentation/cubit/recipes_cubit.dart';
import 'package:smart_recipe_app/presentation/cubit/recipes_state.dart';
import 'package:smart_recipe_app/presentation/pages/details_screen.dart';
import 'package:smart_recipe_app/presentation/pages/favorites_screen.dart';
import 'package:smart_recipe_app/presentation/widgets/recipe_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _tabIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_tabIndex == 0 ? 'Smart Recipe App' : 'Favorites'),
        actions: _tabIndex == 0
            ? [
                IconButton(
                  onPressed: context.read<RecipesCubit>().toggleViewMode,
                  icon: BlocBuilder<RecipesCubit, RecipesState>(
                    builder: (context, state) {
                      return Icon(
                        state.viewMode == RecipesViewMode.grid
                            ? Icons.view_list
                            : Icons.grid_view,
                      );
                    },
                  ),
                ),
              ]
            : null,
      ),
      body: _tabIndex == 0 ? const _RecipesBody() : const FavoritesScreen(),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _tabIndex,
        onDestinationSelected: (index) => setState(() => _tabIndex = index),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.restaurant_menu), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.favorite), label: 'Favorites'),
        ],
      ),
    );
  }
}

class _RecipesBody extends StatelessWidget {
  const _RecipesBody();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RecipesCubit, RecipesState>(
      builder: (context, state) {
        if (state.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state.errorMessage != null) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(state.errorMessage!),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: context.read<RecipesCubit>().loadRecipes,
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        if (state.recipes.isEmpty) {
          return const Center(child: Text('No recipes found.'));
        }

        return state.viewMode == RecipesViewMode.grid
            ? _RecipeGrid(recipes: state.recipes)
            : _RecipeList(recipes: state.recipes);
      },
    );
  }
}

class _RecipeGrid extends StatelessWidget {
  const _RecipeGrid({required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        childAspectRatio: 0.72,
      ),
      itemCount: recipes.length,
      itemBuilder: (context, index) => _RecipeTile(recipe: recipes[index]),
    );
  }
}

class _RecipeList extends StatelessWidget {
  const _RecipeList({required this.recipes});

  final List<Recipe> recipes;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: recipes.length,
      itemBuilder: (context, index) {
        final recipe = recipes[index];
        return SizedBox(
          height: 180,
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _RecipeTile(recipe: recipe),
          ),
        );
      },
    );
  }
}

class _RecipeTile extends StatelessWidget {
  const _RecipeTile({required this.recipe});

  final Recipe recipe;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoritesCubit, FavoritesState>(
      builder: (context, state) {
        final isFavorite = state.favorites.any((item) => item.id == recipe.id);
        return RecipeCard(
          recipe: recipe,
          isFavorite: isFavorite,
          onFavoritePressed: () async {
            final favoritesCubit = context.read<FavoritesCubit>();
            if (isFavorite) {
              await favoritesCubit.deleteFavorite(recipe.id);
            } else {
              await favoritesCubit.addToFavorites(recipe);
            }
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  isFavorite
                      ? '${recipe.title} removed from favorites'
                      : '${recipe.title} added to favorites',
                ),
              ),
            );
          },
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => DetailsScreen(recipe: recipe)),
            );
          },
          onLongPress: () async {
            await context.read<FavoritesCubit>().addToFavorites(recipe);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${recipe.title} added to favorites')),
            );
          },
        );
      },
    );
  }
}
