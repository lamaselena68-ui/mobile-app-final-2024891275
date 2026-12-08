

import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/favorites_storage.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class FavoritesScreen extends StatefulWidget {
  final MealApi api;

  const FavoritesScreen({
    super.key,
    required this.api,
  });

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  final FavoritesStorage storage = FavoritesStorage();

  late Future<List<Meal>> favoritesFuture;

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  void loadFavorites() {
    favoritesFuture = storage.getFavorites();
  }

  Future<void> refreshFavorites() async {
    setState(() {
      loadFavorites();
    });
    await favoritesFuture;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4E9),
      appBar: AppBar(
        title: const Text(
          'My Favorites',
          style: TextStyle(
            color: Color(0xFF35452F),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFFEFA),
        foregroundColor: const Color(0xFF35452F),
        elevation: 0,
        actions: [
          IconButton(
            onPressed: refreshFavorites,
            icon: const Icon(
              Icons.refresh,
              color: Color(0xFF84966B),
            ),
            tooltip: 'Refresh favorites',
          ),
        ],
      ),
      body: FutureBuilder<List<Meal>>(
        future: favoritesFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: Color(0xFF84966B),
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'Could not load favorites.',
                    style: TextStyle(
                      color: Color(0xFF35452F),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF84966B),
                      foregroundColor: const Color(0xFFFFFEFA),
                    ),
                    onPressed: refreshFavorites,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final meals = snapshot.data ?? [];

          if (meals.isEmpty) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.favorite_border,
                    size: 65,
                    color: Color(0xFFD87550),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No favorite recipes yet.',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF35452F),
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'Tap the heart on a recipe to save it.',
                    style: TextStyle(
                      color: Color(0xFF84966B),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: const Color(0xFF84966B),
            onRefresh: refreshFavorites,
            child: GridView.builder(
              padding: const EdgeInsets.all(12),
              gridDelegate:
                  const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
              ),
              itemCount: meals.length,
              itemBuilder: (context, index) {
                final meal = meals[index];

                return MealCard(
                  meal: meal,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealDetailScreen(
                          api: widget.api,
                          mealId: meal.id,
                        ),
                      ),
                    );

                    if (mounted) {
                      await refreshFavorites();
                    }
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}
