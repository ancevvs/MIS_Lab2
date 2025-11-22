import 'package:flutter/material.dart';
import '../models/meal_model.dart';
import '../services/api_service.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/meal_grid.dart';
import 'detailed.dart';

class CategoryScreen extends StatefulWidget {
  final String category;

  const CategoryScreen({super.key, required this.category});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final ApiService apiService = ApiService();
  List<MealModel> meals = [];
  List<MealModel> filteredMeals = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    fetchMeals();
  }

  Future<void> fetchMeals() async {
    final result = await apiService.loadMealsByCategory(widget.category);
    setState(() {
      meals = result;
      filteredMeals = result;
      isLoading = false;
    });
  }

  void filterMeals(String query) async {
    if (query.isEmpty) {
      setState(() {
        filteredMeals = meals;
      });
    } else {
      final result = await apiService.searchMeals(query);
      setState(() {
        filteredMeals =
            result.where((meal) => meals.any((m) => m.id == meal.id)).toList();
      });
    }
  }

  void openMealDetails(MealModel meal) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Detailed(mealId: meal.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF868686),
        elevation: 4,
        centerTitle: true,
        title: const RandomRecipeButton(),
      ),
      body: isLoading
          ? const Center(
        child: CircularProgressIndicator(
          color: Color(0xFFFFA561),
        ),
      )
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search meals...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Color(0xFFFFA561)),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: filterMeals,
            ),
          ),
          Expanded(
            child: MealGrid(
              meals: filteredMeals,
              onMealTap: openMealDetails,
            ),
          ),
        ],
      ),
    );
  }
}
