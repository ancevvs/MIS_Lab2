import 'package:flutter/material.dart';
import '../services/api_service.dart';
import '../models/meal_detail_model.dart';
import '../screens/detailed.dart';

class RandomRecipeButton extends StatelessWidget {
  const RandomRecipeButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        ApiService api = ApiService();
        MealDetailModel? randomMeal = await api.loadRandomMeal();

        if (randomMeal != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => Detailed(mealId: randomMeal.id),
            ),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFFFA561),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
      ),
      child: const Text(
        'Random Recipe',
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
