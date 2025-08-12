import 'package:find_recipee/models/recipe.dart';
import 'package:find_recipee/providers/recipe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';



class RecipeDetailScreen extends StatelessWidget {
  final Recipe recipe;
  const RecipeDetailScreen({required this.recipe, super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<RecipeProvider>(context);
    final fav = prov.isFavorite(recipe);
    return Scaffold(
      appBar: AppBar(
        title: Text(recipe.title),
        actions: [
          IconButton(
            icon: Icon(fav ? Icons.favorite : Icons.favorite_border),
            onPressed: () => prov.toggleFavorite(recipe),
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          if (recipe.thumbnail.isNotEmpty) Image.network(recipe.thumbnail),
          const SizedBox(height: 8),
          Text(recipe.title, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text('${recipe.category} • ${recipe.area}'),
          const SizedBox(height: 12),
          const Text('Ingredients', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          ...recipe.ingredients.map((i) => ListTile(title: Text(i))).toList(),
          const SizedBox(height: 12),
          const Text('Instructions', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(recipe.instructions),
        ]),
      ),
    );
  }
}