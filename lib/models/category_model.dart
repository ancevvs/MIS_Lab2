class CategoryModel {
  String id;
  String name;
  String thumb;
  String description;

  CategoryModel({
    required this.id,
    required this.name,
    required this.thumb,
    required this.description,
  });

  CategoryModel.fromJson(Map<String, dynamic> data)
      : id = data['idCategory'] ?? '',
        name = data['strCategory'] ?? '',
        thumb = data['strCategoryThumb'] ?? '',
        description = data['strCategoryDescription'] ?? '';

  Map<String, dynamic> toJson() => {
    'idCategory': id,
    'strCategory': name,
    'strCategoryThumb': thumb,
    'strCategoryDescription': description,
  };
}
