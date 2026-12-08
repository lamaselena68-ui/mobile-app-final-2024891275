

import 'package:material_ui/material_ui.dart';

import '../models/category.dart';
import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class MealListScreen extends StatefulWidget {
  final MealApi api;
  final Category category;

  const MealListScreen({
    super.key,
    required this.api,
    required this.category,
  });

  @override
  State<MealListScreen> createState() => _MealListScreenState();
}

class _MealListScreenState extends State<MealListScreen> {
  late Future<List<Meal>> mealsFuture;

  @override
  void initState() {
    super.initState();
    mealsFuture =
        widget.api.fetchMealsByCategory(widget.category.name);
  }

  void retryLoading() {
    setState(() {
      mealsFuture =
          widget.api.fetchMealsByCategory(widget.category.name);
    });
  }

  Future<void> refreshMeals() async {
    final newFuture =
        widget.api.fetchMealsByCategory(widget.category.name);

    setState(() {
      mealsFuture = newFuture;
    });

    try {
      await newFuture;
    } catch (_) {
      // FutureBuilder displays the error and Retry button.
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4E9),
      appBar: AppBar(
        title: Text(
          widget.category.name,
          style: const TextStyle(
            color: Color(0xFF35452F),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFFFFEFA),
        foregroundColor: const Color(0xFF35452F),
        elevation: 0,
      ),
      body: FutureBuilder<List<Meal>>(
        future: mealsFuture,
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
                    'Could not load meals.',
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
                    onPressed: retryLoading,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final meals = snapshot.data ?? [];

          if (meals.isEmpty) {
            return RefreshIndicator(
              color: const Color(0xFF84966B),
              onRefresh: refreshMeals,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: const [
                  SizedBox(height: 250),
                  Center(
                    child: Text(
                      'No meals found in this category.',
                      style: TextStyle(
                        color: Color(0xFF35452F),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            color: const Color(0xFF84966B),
            onRefresh: refreshMeals,
            child: GridView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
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
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MealDetailScreen(
                          api: widget.api,
                          mealId: meal.id,
                        ),
                      ),
                    );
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
