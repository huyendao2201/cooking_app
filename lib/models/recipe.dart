/// Model Recipe - Đại diện cho một công thức nấu ăn
class Recipe {
  final int id;
  final String title;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> steps;

  Recipe({
    required this.id,
    required this.title,
    required this.imageUrl,
    required this.ingredients,
    required this.steps,
  });

  /// Factory constructor để tạo Recipe từ JSON (dùng khi kết nối API)
  factory Recipe.fromJson(Map<String, dynamic> json) {
    return Recipe(
      id: json['id'] as int,
      title: json['title'] as String,
      imageUrl: json['image_url'] as String,
      ingredients: List<String>.from(json['ingredients'] as List),
      steps: List<String>.from(json['steps'] as List),
    );
  }

  /// Chuyển Recipe thành JSON (dùng khi gửi dữ liệu lên API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'image_url': imageUrl,
      'ingredients': ingredients,
      'steps': steps,
    };
  }
}
