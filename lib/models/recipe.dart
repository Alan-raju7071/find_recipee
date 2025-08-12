import 'package:hive/hive.dart';
part 'recipe.g.dart';

@HiveType(typeId: 0)
class Recipe {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String title;

  @HiveField(2)
  final String category;

  @HiveField(3)
  final String area;

  @HiveField(4)
  final String instructions;

  @HiveField(5)
  final String thumbnail;

  @HiveField(6)
  final List<String> ingredients;

  Recipe({
    required this.id,
    required this.title,
    required this.category,
    required this.area,
    required this.instructions,
    required this.thumbnail,
    required this.ingredients,
  });

  factory Recipe.fromMealDbJson(Map<String, dynamic> json) {
    final List<String> ingredients = [];
    for (var i = 1; i <= 20; i++) {
      final k = 'strIngredient\$i';
      final m = 'strMeasure\$i';
      final ing = json[k];
      final mea = json[m];
      if (ing != null && (ing as String).trim().isNotEmpty) {
        final s = ((mea ?? '') as String).trim();
        ingredients.add(s.isEmpty ? ing : '\$ing - \$s');
      }
    }

    return Recipe(
      id: json['idMeal'] ?? '',
      title: json['strMeal'] ?? '',
      category: json['strCategory'] ?? '',
      area: json['strArea'] ?? '',
      instructions: json['strInstructions'] ?? '',
      thumbnail: json['strMealThumb'] ?? '',
      ingredients: ingredients,
    );
  }
}