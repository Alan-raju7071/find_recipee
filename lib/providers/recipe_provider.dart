import 'package:find_recipee/models/recipe.dart';
import 'package:find_recipee/services/api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:hive/hive.dart';


class RecipeProvider extends ChangeNotifier {
  final ApiService apiService;
  List<Recipe> _results = [];
  bool _loading = false;
  String _error = '';

  Box<Recipe>? _favoritesBox;

  RecipeProvider({required this.apiService});

  List<Recipe> get results => _results;
  bool get loading => _loading;
  String get error => _error;

  Future<void> initFavorites() async {
    _favoritesBox = await Hive.openBox<Recipe>('favorites');
    notifyListeners();
  }

  List<Recipe> get favorites => _favoritesBox?.values.toList() ?? [];

  bool isFavorite(Recipe r) => _favoritesBox?.containsKey(r.id) ?? false;

  Future<void> toggleFavorite(Recipe r) async {
    if (_favoritesBox == null) await initFavorites();
    if (isFavorite(r)) {
      await _favoritesBox!.delete(r.id);
    } else {
      await _favoritesBox!.put(r.id, r);
    }
    notifyListeners();
  }

  Future<void> search(String query, {bool byIngredient = false}) async {
    _loading = true;
    _error = '';
    notifyListeners();

    try {
      if (query.trim().isEmpty) {
        _results = [];
      } else {
        _results = byIngredient
            ? await apiService.searchByIngredient(query)
            : await apiService.searchByName(query);
      }
    } catch (e) {
      _error = e.toString();
      _results = [];
    }

    _loading = false;
    notifyListeners();
  }
}