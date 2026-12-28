import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';
import '../models/meal_detail.dart';

class ApiService {
  Future<Map<String, dynamic>> _get(String path) async {
    final response = await http.get(
      Uri.parse('https://www.themealdb.com/api/json/v1/1/$path'),
    );
    if (response.statusCode != 200) throw Exception('API error');
    return json.decode(response.body);
  }

  Future<List<MealCategory>> loadCategories() async {
    final data = await _get('categories.php');
    return [for (final c in data['categories']) MealCategory.fromJson(c)];
  }

  Future<List<Meal>> loadMeals(String category) async {
    final data = await _get('filter.php?c=${Uri.encodeQueryComponent(category)}');
    return [for (final m in data['meals'] ?? []) Meal.fromJson(m)];
  }

  // search.php пребарува сè, па ја филтрираме категоријата
  Future<List<Meal>> searchMeals(String query, String category) async {
    final data = await _get('search.php?s=${Uri.encodeQueryComponent(query)}');
    return [
      for (final m in data['meals'] ?? [])
        if (m['strCategory'] == category) Meal.fromJson(m)
    ];
  }

  // id == null значи рандом рецепт
  Future<MealDetail> loadMeal(String? id) async {
    final data = await _get(id == null ? 'random.php' : 'lookup.php?i=$id');
    return MealDetail.fromJson(data['meals'][0]);
  }
}
