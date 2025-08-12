import 'package:find_recipee/providers/recipe_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import 'recipe_detail_screen.dart';
import 'favorites_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _controller = TextEditingController();
  bool _byIngredient = false;

  @override
  Widget build(BuildContext context) {
    final prov = Provider.of<RecipeProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipe Finder'),
        actions: [
          IconButton(
            icon: const Icon(Icons.favorite),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen())),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Row(children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  decoration: const InputDecoration(hintText: 'Search by name or ingredient'),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () => prov.search(_controller.text, byIngredient: _byIngredient),
                child: const Text('Search'),
              )
            ]),
            Row(
              children: [
                const Text('Search by ingredient'),
                Switch(value: _byIngredient, onChanged: (v) => setState(() => _byIngredient = v)),
              ],
            ),
            const SizedBox(height: 8),
            if (prov.loading) const LinearProgressIndicator(),
            if (prov.error.isNotEmpty) Text('Error: \${prov.error}'),
            Expanded(
              child: prov.results.isEmpty
                  ? const Center(child: Text('No results'))
                  : GridView.builder(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.75),
                      itemCount: prov.results.length,
                      itemBuilder: (context, i) {
                        final r = prov.results[i];
                        return GestureDetector(
                          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RecipeDetailScreen(recipe: r))),
                          child: Card(
                            clipBehavior: Clip.antiAlias,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(child: r.thumbnail.isNotEmpty ? Image.network(r.thumbnail, fit: BoxFit.cover, width: double.infinity) : const SizedBox()),
                                Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Text(r.title, maxLines: 2, overflow: TextOverflow.ellipsis),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}