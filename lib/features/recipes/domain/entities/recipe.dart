class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    required this.image,
    required this.category,
    required this.area,
    required this.instructions,
    required this.ingredients,
  });

  final String id;
  final String title;
  final String image;
  final String category;
  final String area;
  final String instructions;
  final List<String> ingredients;
}
