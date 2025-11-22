import 'package:flutter/material.dart';
import 'screens/categories.dart';
import 'screens/category.dart';
import 'screens/detailed.dart';

void main() {
  runApp(const RecipesApp());
}

class RecipesApp extends StatelessWidget {
  const RecipesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipes App',
      theme: ThemeData(
        primaryColor:  Color(0xFF868686),
        scaffoldBackgroundColor: const Color(0xFFF8F8F8),
        appBarTheme:  AppBarTheme(
          backgroundColor: Color(0xFF868686),
          elevation: 4,
        ),
        progressIndicatorTheme: const ProgressIndicatorThemeData(
          color: Colors.orange,
        ),
        inputDecorationTheme: InputDecorationTheme(
          focusedBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Colors.orange),
            borderRadius: BorderRadius.circular(12),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const CategoriesScreen(),
      },
      debugShowCheckedModeBanner: false,
    );
  }
}

