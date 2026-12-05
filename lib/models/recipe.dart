/// Bahan dari sebuah resep (tabel `recipe_ingredients`).
class RecipeIngredient {
  const RecipeIngredient({
    required this.id,
    required this.recipeId,
    required this.name,
    this.quantityText,
  });

  final String id;
  final String recipeId;
  final String name;
  final String? quantityText;

  factory RecipeIngredient.fromMap(Map<String, dynamic> map) {
    return RecipeIngredient(
      id: map['id'] as String,
      recipeId: map['recipe_id'] as String,
      name: (map['name'] as String).trim().toLowerCase(),
      quantityText: map['quantity_text'] as String?,
    );
  }
}

/// Data resep (tabel `recipes`), beserta bahan-bahannya bila di-query
/// dengan `select('*, recipe_ingredients(*)')`.
class Recipe {
  const Recipe({
    required this.id,
    required this.title,
    this.description,
    this.imageUrl,
    this.cookTime,
    this.servings,
    this.steps = const [],
    this.ingredients = const [],
  });

  final String id;
  final String title;
  final String? description;
  final String? imageUrl;
  final int? cookTime;
  final int? servings;
  final List<String> steps;
  final List<RecipeIngredient> ingredients;

  factory Recipe.fromMap(Map<String, dynamic> map) {
    final rawIngredients = map['recipe_ingredients'] as List<dynamic>? ?? [];
    final rawSteps = map['steps'] as List<dynamic>? ?? [];

    return Recipe(
      id: map['id'] as String,
      title: map['title'] as String,
      description: map['description'] as String?,
      imageUrl: map['image_url'] as String?,
      cookTime: map['cook_time'] as int?,
      servings: map['servings'] as int?,
      steps: rawSteps.map((e) => e as String).toList(),
      ingredients: rawIngredients
          .map((e) => RecipeIngredient.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  String get cookTimeLabel => cookTime == null ? '-' : '$cookTime menit';

  String get servingsLabel => servings == null ? '-' : '$servings porsi';
}
