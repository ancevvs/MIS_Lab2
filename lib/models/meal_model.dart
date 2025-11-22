class MealModel {
  String id;
  String name;
  String thumb;

  MealModel({
    required this.id,
    required this.name,
    required this.thumb,
  });

  MealModel.fromJson(Map<String, dynamic> data)
      : id = data['idMeal'] ?? '',
        name = data['strMeal'] ?? '',
        thumb = data['strMealThumb'] ?? '';

  Map<String, dynamic> toJson() => {
    'idMeal': id,
    'strMeal': name,
    'strMealThumb': thumb,
  };
}
