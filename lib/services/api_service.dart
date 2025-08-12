


import 'package:dio/dio.dart';
import 'package:find_recipee/models/recipe.dart';

class ApiService {
  final Dio _dio;
  ApiService([Dio? dio]) : _dio = dio ?? Dio();



  Future<List<Recipe>> searchByName(String query) async {
    final resp = await _dio.get('https://www.themealdb.com/api/json/v1/1/search.php', queryParameters: {'s': query});
    if (resp.statusCode == 200) {
      final data = resp.data as Map<String, dynamic>;
      final meals = data['meals'];
      if (meals == null) return [];
      return (meals as List).map((m) => Recipe.fromMealDbJson(m as Map<String, dynamic>)).toList();
    }
    throw Exception('API error');
  }

  Future<List<Recipe>> searchByIngredient(String ingredient) async {
    final resp = await _dio.get('https://www.themealdb.com/api/json/v1/1/filter.php', queryParameters: {'i': ingredient});
    if (resp.statusCode == 200) {
      final data = resp.data as Map<String, dynamic>;
      final meals = data['meals'];
      if (meals == null) return [];
      // filter endpoint returns only id, name, thumb so we must fetch full details per id
      final List<Recipe> results = [];
      for (var m in meals as List) {
        final id = m['idMeal'];
        final detail = await getRecipeById(id as String);
        results.add(detail);
      }
      return results;
    }
    throw Exception('API error');
  }

  Future<Recipe> getRecipeById(String id) async {
    final resp = await _dio.get('https://www.themealdb.com/api/json/v1/1/lookup.php', queryParameters: {'i': id});
    if (resp.statusCode == 200) {
      final data = resp.data as Map<String, dynamic>;
      final meals = data['meals'];
      if (meals == null) throw Exception('Not found');
      return Recipe.fromMealDbJson((meals as List).first as Map<String, dynamic>);
    }
    throw Exception('API error');
  }
}
