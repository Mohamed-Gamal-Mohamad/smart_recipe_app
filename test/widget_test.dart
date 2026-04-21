import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:smart_recipe_app/features/recipes/domain/entities/recipe.dart';
import 'package:smart_recipe_app/presentation/widgets/recipe_card.dart';

void main() {
  testWidgets('favorite button toggles add and remove states', (
    WidgetTester tester,
  ) async {
    const recipe = Recipe(
      id: '1',
      title: 'Koshari',
      image: 'https://example.com/koshari.jpg',
      category: 'Egyptian',
      area: 'Egypt',
      instructions: 'Mix ingredients and cook.',
      ingredients: ['Rice', 'Lentils', 'Pasta'],
    );

    var isFavorite = false;
    var presses = 0;

    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: Center(
                child: SizedBox(
                  width: 220,
                  height: 260,
                  child: RecipeCard(
                    recipe: recipe,
                    isFavorite: isFavorite,
                    onFavoritePressed: () {
                      setState(() => isFavorite = !isFavorite);
                      presses++;
                    },
                    onTap: () {},
                    onLongPress: () {},
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );

    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);

    await tester.tap(find.byTooltip('Add to favorites'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(presses, 1);
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(find.byIcon(Icons.favorite_border), findsNothing);

    await tester.tap(find.byTooltip('Remove from favorites'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(presses, 2);
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.favorite), findsNothing);
  });
}
