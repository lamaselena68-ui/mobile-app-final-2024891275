
import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:recipe_explorer/services/meal_api.dart';

void main() {
  group('MealApi', () {
    test('fetches categories successfully', () async {
      final client = MockClient((request) async {
        expect(request.url.path, contains('categories.php'));

        return http.Response(
          jsonEncode({
            'categories': [
              {
                'idCategory': '1',
                'strCategory': 'Beef',
                'strCategoryThumb': 'https://example.com/beef.jpg',
              }
            ]
          }),
          200,
        );
      });

      final api = MealApi(client: client);
      final categories = await api.fetchCategories();

      expect(categories.length, 1);
      expect(categories.first.name, 'Beef');

      client.close();
    });

    test('returns an empty list when no meals are found', () async {
      final client = MockClient((request) async {
        return http.Response(jsonEncode({'meals': null}), 200);
      });

      final api = MealApi(client: client);
      final meals = await api.searchMeals('Unknown Dish');

      expect(meals, isEmpty);

      client.close();
    });

    test('throws an exception when the API request fails', () async {
      final client = MockClient((request) async {
        return http.Response('Server error', 500);
      });

      final api = MealApi(client: client);

      expect(
        () => api.fetchCategories(),
        throwsException,
      );

      client.close();
    });

    test('fetches meals by category successfully', () async {
      final client = MockClient((request) async {
        expect(request.url.queryParameters['c'], 'Beef');

        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Teriyaki Chicken',
                'strMealThumb': 'https://example.com/chicken.jpg',
              }
            ]
          }),
          200,
        );
      });

      final api = MealApi(client: client);
      final meals = await api.fetchMealsByCategory('Beef');

      expect(meals.length, 1);
      expect(meals.first.id, '52772');

      client.close();
    });

    test('fetches full meal details successfully', () async {
      final client = MockClient((request) async {
        expect(request.url.queryParameters['i'], '52772');

        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Teriyaki Chicken',
                'strMealThumb': 'https://example.com/chicken.jpg',
                'strCategory': 'Chicken',
                'strArea': 'Japanese',
                'strInstructions': 'Cook the chicken.',
                'strIngredient1': 'Chicken',
                'strMeasure1': '500g',
              }
            ]
          }),
          200,
        );
      });

      final api = MealApi(client: client);
      final meal = await api.fetchMealDetails('52772');

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');

      client.close();
    });

    test('fetches a random meal successfully', () async {
      final client = MockClient((request) async {
        expect(request.url.path, contains('random.php'));

        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '52772',
                'strMeal': 'Teriyaki Chicken',
                'strMealThumb': 'https://example.com/chicken.jpg',
              }
            ]
          }),
          200,
        );
      });

      final api = MealApi(client: client);
      final meal = await api.fetchRandomMeal();

      expect(meal.id, '52772');
      expect(meal.name, 'Teriyaki Chicken');

      client.close();
    });
  });
}
