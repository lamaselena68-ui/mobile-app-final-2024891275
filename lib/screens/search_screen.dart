

import 'package:material_ui/material_ui.dart';

import '../models/meal.dart';
import '../services/meal_api.dart';
import '../widgets/meal_card.dart';
import 'meal_detail_screen.dart';

class SearchScreen extends StatefulWidget {
  final MealApi api;

  const SearchScreen({
    super.key,
    required this.api,
  });

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController searchController =
      TextEditingController();

  Future<List<Meal>>? searchFuture;

  void searchMeals(String query) {
    final trimmedQuery = query.trim();

    if (trimmedQuery.isEmpty) {
      setState(() {
        searchFuture = null;
      });
      return;
    }

    setState(() {
      searchFuture = widget.api.searchMeals(trimmedQuery);
    });
  }

  void retrySearch() {
    searchMeals(searchController.text);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4E9),
      appBar: AppBar(
        title: const Text(
          'Search Recipes',
          style: TextStyle(
            color: Color(0xFF35452F),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFFFFFEFA),
        foregroundColor: const Color(0xFF35452F),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              controller: searchController,
              style: const TextStyle(
                color: Color(0xFF35452F),
              ),
              decoration: InputDecoration(
                filled: true,
                fillColor: const Color(0xFFFFFEFA),
                hintText: 'Search meals by name...',
                hintStyle: const TextStyle(
                  color: Color(0xFF84966B),
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: Color(0xFF84966B),
                ),
                suffixIcon: IconButton(
                  icon: const Icon(
                    Icons.clear,
                    color: Color(0xFFD87550),
                  ),
                  onPressed: () {
                    searchController.clear();
                    setState(() {
                      searchFuture = null;
                    });
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE8DFC9),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFFE8DFC9),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Color(0xFF84966B),
                    width: 2,
                  ),
                ),
              ),
              onSubmitted: searchMeals,
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF84966B),
                  foregroundColor: const Color(0xFFFFFEFA),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  elevation: 0,
                ),
                onPressed: () {
                  searchMeals(searchController.text);
                },
                child: const Text('Search'),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            child: searchFuture == null
                ? const Center(
                    child: Text(
                      'Search for your favorite meals.',
                      style: TextStyle(
                        color: Color(0xFF35452F),
                      ),
                    ),
                  )
                : FutureBuilder<List<Meal>>(
                    future: searchFuture,
                    builder: (context, snapshot) {
                      if (snapshot.connectionState ==
                          ConnectionState.waiting) {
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
                                'Something went wrong. Please try again.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Color(0xFF35452F),
                                ),
                              ),
                              const SizedBox(height: 12),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                      const Color(0xFF84966B),
                                  foregroundColor:
                                      const Color(0xFFFFFEFA),
                                ),
                                onPressed: retrySearch,
                                child: const Text('Retry'),
                              ),
                            ],
                          ),
                        );
                      }

                      final meals = snapshot.data ?? [];

                      if (meals.isEmpty) {
                        return const Center(
                          child: Text(
                            'No recipes found.',
                            style: TextStyle(
                              color: Color(0xFF35452F),
                            ),
                          ),
                        );
                      }

                      return GridView.builder(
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
                                  builder: (context) =>
                                      MealDetailScreen(
                                    api: widget.api,
                                    mealId: meal.id,
                                  ),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
