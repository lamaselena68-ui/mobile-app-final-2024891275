
import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category.dart';
import '../models/meal.dart';

class MealApi {
  static const String baseUrl =
      'https://www.themealdb.com/api/json/v1/1';

  final http.Client client;

  MealApi({http.Client? client})
      : client = client ?? http.Client();

  // 1. Fetch all meal categories
  Future<List<Category>> fetchCategories() async {
    final url = Uri.parse('$baseUrl/categories.php');
    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load categories');
    }

    final data = jsonDecode(response.body);
    final List categories = data['categories'];

    return categories
        .map((json) => Category.fromJson(json))
        .toList();
  }

  // 2. Fetch meals belonging to one category
  Future<List<Meal>> fetchMealsByCategory(String category) async {
    final url = Uri.parse('$baseUrl/filter.php')
        .replace(queryParameters: {'c': category});

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meals');
    }

    final data = jsonDecode(response.body);
    final List? meals = data['meals'];

    if (meals == null) {
      return [];
    }

    return meals
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  // 3. Fetch full details of one meal
  Future<Meal> fetchMealDetails(String mealId) async {
    final url = Uri.parse('$baseUrl/lookup.php')
        .replace(queryParameters: {'i': mealId});

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load meal details');
    }

    final data = jsonDecode(response.body);
    final List? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      throw Exception('Meal not found');
    }

    return Meal.fromJson(meals[0]);
  }

  // 4. Search meals by name
  Future<List<Meal>> searchMeals(String query) async {
    final url = Uri.parse('$baseUrl/search.php')
        .replace(queryParameters: {'s': query});

    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to search meals');
    }

    final data = jsonDecode(response.body);
    final List? meals = data['meals'];

    if (meals == null) {
      return [];
    }

    return meals
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  // 5. Fetch one random meal
  Future<Meal> fetchRandomMeal() async {
    final url = Uri.parse('$baseUrl/random.php');
    final response = await client.get(url);

    if (response.statusCode != 200) {
      throw Exception('Failed to load random meal');
    }

    final data = jsonDecode(response.body);
    final List? meals = data['meals'];

    if (meals == null || meals.isEmpty) {
      throw Exception('Random meal not found');
    }

    return Meal.fromJson(meals[0]);
  }
}
