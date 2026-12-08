
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/meal.dart';

class FavoritesStorage {
  static const String _favoritesKey = 'favorite_meals';

  // 1. Load saved favorite meals
  Future<List<Meal>> getFavorites() async {
    final prefs = await SharedPreferences.getInstance();

    final savedData = prefs.getString(_favoritesKey);

    if (savedData == null) {
      return [];
    }

    final List decodedData = jsonDecode(savedData);

    return decodedData
        .map((json) => Meal.fromJson(json))
        .toList();
  }

  // 2. Save favorite meals
  Future<void> saveFavorites(List<Meal> meals) async {
    final prefs = await SharedPreferences.getInstance();

    final encodedData = jsonEncode(
      meals.map((meal) => {
        'idMeal': meal.id,
        'strMeal': meal.name,
        'strMealThumb': meal.imageUrl,
        'strCategory': meal.category,
        'strArea': meal.area,
        'strInstructions': meal.instructions,
        for (int i = 0; i < meal.ingredients.length; i++)
          'strIngredient${i + 1}':
              meal.ingredients[i],
      }).toList(),
    );

    await prefs.setString(_favoritesKey, encodedData);
  }

  // 3. Add a meal to favorites
  Future<void> addFavorite(Meal meal) async {
    final favorites = await getFavorites();

    final alreadyExists =
        favorites.any((item) => item.id == meal.id);

    if (!alreadyExists) {
      favorites.add(meal);
      await saveFavorites(favorites);
    }
  }

  // 4. Remove a meal from favorites
  Future<void> removeFavorite(String mealId) async {
    final favorites = await getFavorites();

    favorites.removeWhere((meal) => meal.id == mealId);

    await saveFavorites(favorites);
  }
}
