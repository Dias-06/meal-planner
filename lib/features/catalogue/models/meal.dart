class Meal {
  final String id;
  final String name;
  final String category;
  final String area;
  final String thumbUrl;
  final String instructions;

  const Meal({
    required this.id,
    required this.name,
    required this.category,
    required this.area,
    required this.thumbUrl,
    required this.instructions,
  });

  factory Meal.fromJson(Map<String, dynamic> json) {
    return Meal(
      id: json['idMeal'] as String,
      name: json['strMeal'] as String,
      category: json['strCategory'] as String? ?? '',
      area: json['strArea'] as String? ?? '',
      thumbUrl: json['strMealThumb'] as String? ?? '',
      instructions: json['strInstructions'] as String? ?? "",
    );
  }
}
