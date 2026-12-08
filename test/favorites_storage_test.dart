import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:recipe_explorer/models/meal.dart';
import 'package:recipe_explorer/services/favorites_storage.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FavoritesStorage storage;

  setUp(() {
    SharedPreferences.setMockInitialValues({});
    storage = FavoritesStorage();
  });

  final meal = Meal(
    id: '52772',
    name: 'Teriyaki Chicken',
    imageUrl: 'https://example.com/chicken.jpg',
    category: 'Chicken',
    area: 'Japanese',
    instructions: 'Cook the chicken.',
    ingredients: ['500g Chicken', '2 tbsp Soy Sauce'],
  );

  test('returns an empty list when no favorites are saved', () async {
    final favorites = await storage.getFavorites();

    expect(favorites, isEmpty);
  });

  test('adds a favorite without duplicates', () async {
    await storage.addFavorite(meal);
    await storage.addFavorite(meal);

    final favorites = await storage.getFavorites();

    expect(favorites.length, 1);
    expect(favorites.first.name, 'Teriyaki Chicken');
  });

  test('removes a favorite by its ID', () async {
    await storage.addFavorite(meal);
    await storage.removeFavorite('52772');

    final favorites = await storage.getFavorites();

    expect(favorites, isEmpty);
  });
}