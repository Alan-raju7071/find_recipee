import 'package:find_recipee/providers/recipe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'recipe_detail_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<RecipeProvider>(context);
    final favs = prov.favorites;
    return Scaffold(
      appBar: AppBar(title: const Text('Favorites')),
      body: favs.isEmpty
          ? const Center(child: Text('No favorites yet'))
          : ListView.builder(
              itemCount: favs.length,
              itemBuilder: (context, i) {
                final r = favs[i];
                return ListTile(
                  leading: r.thumbnail.isNotEmpty ? Image.network(r.thumbnail, width: 56, fit: BoxFit.cover) : null,
                  title: Text(r.title),
                  subtitle: Text(r.category),
                  trailing: IconButton(icon: const Icon(Icons.delete), onPressed: () => prov.toggleFavorite(r)),
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: r))),
                );
              },
            ),
    );
  }
}