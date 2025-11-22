import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail_model.dart';
import '../widgets/random_recipe_button.dart';
import '../widgets/recipedetails.dart';

class Detailed extends StatelessWidget {
  final String mealId;

  const Detailed({super.key, required this.mealId});

  @override
  Widget build(BuildContext context) {
    ApiService apiService = ApiService();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF868686),
        elevation: 0,
        centerTitle: true,
        title: const RandomRecipeButton(),
      ),
      body: FutureBuilder<MealDetailModel?>(
        future: apiService.loadMealDetails(mealId),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError || snapshot.data == null) {
            return const Center(child: Text('Error loading meal'));
          } else {
            MealDetailModel meal = snapshot.data!;
            return RecipeDetails(meal: meal);
          }
        },
      ),
    );
  }
}