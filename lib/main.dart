import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_recipe_app/data/database/app_database.dart';
import 'package:smart_recipe_app/data/datasources/favorite_local_data_source.dart';
import 'package:smart_recipe_app/data/datasources/recipe_remote_data_source.dart';
import 'package:smart_recipe_app/data/network/dio_client.dart';
import 'package:smart_recipe_app/data/repositories/recipe_repository_impl.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/add_favorite.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/get_favorites.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/get_recipes.dart';
import 'package:smart_recipe_app/features/recipes/domain/usecases/remove_favorite.dart';
import 'package:smart_recipe_app/presentation/cubit/favorites_cubit.dart';
import 'package:smart_recipe_app/presentation/cubit/recipes_cubit.dart';
import 'package:smart_recipe_app/presentation/pages/home_screen.dart';

void main() {
  final repository = RecipeRepositoryImpl(
    remoteDataSource: RecipeRemoteDataSource(DioClient.instance),
    localDataSource: FavoriteLocalDataSource(AppDatabase.instance),
  );

  runApp(SmartRecipeApp(repository: repository));
}

class SmartRecipeApp extends StatelessWidget {
  const SmartRecipeApp({super.key, required this.repository});

  final RecipeRepositoryImpl repository;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => RecipesCubit(getRecipes: GetRecipes(repository))
            ..loadRecipes(),
        ),
        BlocProvider(
          create: (_) =>
              FavoritesCubit(
                getFavorites: GetFavorites(repository),
                addFavorite: AddFavorite(repository),
                removeFavorite: RemoveFavorite(repository),
              )..loadFavorites(),
        ),
      ],
      child: MaterialApp(
        title: 'Smart Recipe App',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.orange),
          useMaterial3: true,
        ),
        home: const HomeScreen(),
      ),
    );
  }
}
