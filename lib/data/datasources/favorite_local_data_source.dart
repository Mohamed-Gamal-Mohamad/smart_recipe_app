import 'package:smart_recipe_app/data/database/app_database.dart';
import 'package:smart_recipe_app/data/models/recipe_model.dart';
import 'package:sqflite/sqflite.dart';

class FavoriteLocalDataSource {
  const FavoriteLocalDataSource(this.databaseProvider);

  final AppDatabase databaseProvider;

  Future<List<RecipeModel>> getFavorites() async {
    final db = await databaseProvider.database;
    final rows = await db.query('favorites', orderBy: 'title ASC');
    return rows.map(RecipeModel.fromFavoriteMap).toList();
  }

  Future<void> addFavorite(RecipeModel recipe) async {
    final db = await databaseProvider.database;
    await db.insert(
      'favorites',
      recipe.toFavoriteMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> removeFavorite(String id) async {
    final db = await databaseProvider.database;
    await db.delete('favorites', where: 'id = ?', whereArgs: [id]);
  }
}
