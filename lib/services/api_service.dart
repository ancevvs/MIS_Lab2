import 'dart:convert';
import 'package:http/http.dart' as http;

import '../models/category_model.dart';
import '../models/meal_model.dart';
import '../models/meal_detail_model.dart';

class ApiService {
  static const String baseUrl = "https://www.themealdb.com/api/json/v1/1";

  Future<List<CategoryModel>> loadCategories() async {
    final response = await http.get(
      Uri.parse("$baseUrl/categories.php"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List categories = data["categories"];
      return categories.map((json) => CategoryModel.fromJson(json)).toList();
    }

    return [];
  }

  Future<List<MealModel>> loadMealsByCategory(String category) async {
    final response = await http.get(
      Uri.parse("$baseUrl/filter.php?c=$category"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final List meals = data["meals"];
      return meals.map((json) => MealModel.fromJson(json)).toList();
    }

    return [];
  }

  Future<List<MealModel>> searchMeals(String query) async {
    final response = await http.get(
      Uri.parse("$baseUrl/search.php?s=$query"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["meals"] == null) return [];
      final List meals = data["meals"];
      return meals.map((json) => MealModel.fromJson(json)).toList();
    }

    return [];
  }

  Future<MealDetailModel?> loadMealDetails(String id) async {
    final response = await http.get(
      Uri.parse("$baseUrl/lookup.php?i=$id"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      if (data["meals"] == null) return null;
      return MealDetailModel.fromJson(data["meals"][0]);
    }

    return null;
  }

  Future<MealDetailModel?> loadRandomMeal() async {
    final response = await http.get(
      Uri.parse("$baseUrl/random.php"),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return MealDetailModel.fromJson(data["meals"][0]);
    }

    return null;
  }
}
