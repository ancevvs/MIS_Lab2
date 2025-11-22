import 'package:flutter/material.dart';
import '../models/meal_detail_model.dart';
import 'recipeimage.dart';
import 'sectioncard.dart';

class RecipeDetails extends StatelessWidget {
  final MealDetailModel meal;

  const RecipeDetails({super.key, required this.meal});

  @override
  Widget build(BuildContext context) {
    List<Widget> formatInstructions(String instructions) {
      final steps = instructions
          .split('.')
          .where((s) => s.trim().isNotEmpty)
          .toList();

      return steps
          .map(
            (step) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(fontSize: 16)),
              Expanded(
                child: Text(
                  step.trim(),
                  style: const TextStyle(fontSize: 16, height: 1.5),
                ),
              ),
            ],
          ),
        ),
      )
          .toList();
    }

    List<Widget> formatIngredients(
        List<Map<String, String>> ingredients) {
      return ingredients
          .map(
            (e) => Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('• ', style: TextStyle(fontSize: 16)),
              Expanded(
                child: Text(
                  '${e['measure']} ${e['ingredient']}',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ],
          ),
        ),
      )
          .toList();
    }

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  meal.name,
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4A4A4A),
                  ),
                ),
                Container(
                  height: 4,
                  width: 80,
                  color: const Color(0xFFF09A5A),
                  margin: const EdgeInsets.only(top: 4.0, bottom: 16.0),
                ),
              ],
            ),
          ),
          RecipeImage(
            imageUrl: meal.thumb,
            category: meal.category,
          ),
          const SizedBox(height: 24),

          SectionCard(
            title: 'Ingredients',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: formatIngredients(meal.ingredients),
            ),
          ),
          const SizedBox(height: 24),


          SectionCard(
            title: 'Instructions',
            content: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: formatInstructions(meal.instructions),
            ),
          ),

          if (meal.youtube.isNotEmpty) ...[
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'YouTube: ${meal.youtube}',
                style: const TextStyle(
                  fontSize: 16,
                  color: Colors.blueGrey,
                ),
              ),
            ),
          ],
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}