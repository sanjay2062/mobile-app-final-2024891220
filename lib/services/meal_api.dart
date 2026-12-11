import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List categoryList = data['categories'] ?? [];
    final List<Category> categories = [];

    for (final item in categoryList) {
      categories.add(Category.fromJson(item));
    }

    return categories;
  }

  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$baseUrl/filter.php').replace(
      queryParameters: {'c': category},
    );
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List mealList = data['meals'] ?? [];
    final List<Meal> meals = [];

    for (final item in mealList) {
      meals.add(Meal.fromJson(item));
    }

    return meals;
  }

  Future<Meal?> fetchMealDetails(String id) async {
    final url = Uri.parse('$baseUrl/lookup.php').replace(
      queryParameters: {'i': id},
    );
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load recipe');
    }

    final data = jsonDecode(response.body);
    final List mealList = data['meals'] ?? [];

    if (mealList.isEmpty) {
      return null;
    }

    return Meal.fromJson(mealList[0]);
  }

  Future<List<Meal>> searchMeals(String query) async {
    final name = query.trim();

    if (name.isEmpty) {
      return [];
    }

    final url = Uri.parse('$baseUrl/search.php').replace(
      queryParameters: {'s': name},
    );
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);
    final List mealList = data['meals'] ?? [];
    final List<Meal> meals = [];

    for (final item in mealList) {
      meals.add(Meal.fromJson(item));
    }

    return meals;
  }

  Future<Meal?> fetchRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');
    final response = await http.get(url).timeout(
      const Duration(seconds: 15),
    );

    if (response.statusCode != 200) {
      throw Exception('Failed to load a random recipe');
    }

    final data = jsonDecode(response.body);
    final List mealList = data['meals'] ?? [];

    if (mealList.isEmpty) {
      return null;
    }

    return Meal.fromJson(mealList[0]);
  }
}