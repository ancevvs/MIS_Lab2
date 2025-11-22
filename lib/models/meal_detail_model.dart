class MealDetailModel {
  String id;
  String name;
  String thumb;
  String instructions;
  String youtube;
  String category;
  List<Map<String, String>> ingredients;

  MealDetailModel({
    required this.id,
    required this.name,
    required this.thumb,
    required this.instructions,
    required this.youtube,
    required this.category,
    required this.ingredients,
  });

  MealDetailModel.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'] ?? '',
        name = data['strMeal'] ?? '',
        thumb = data['strMealThumb'] ?? '',
        instructions = data['strInstructions'] ?? '',
        youtube = data['strYoutube'] ?? '',
        category = data['strCategory'] ?? '',
        ingredients = List.generate(20, (i) {
          final ingredient = data['strIngredient${i + 1}']?.toString().trim();
          final measure = data['strMeasure${i + 1}']?.toString().trim();
          if (ingredient != null && ingredient.isNotEmpty) {
            return {'ingredient': ingredient, 'measure': measure ?? ''};
          }
          return null;
        }).whereType<Map<String, String>>().toList();

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': thumb,
    'strInstructions': instructions,
    'strYoutube': youtube,
    'strCategory': category,
    'ingredients': ingredients,
  };
}
