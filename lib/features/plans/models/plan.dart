class Plan {
  final String id;
  final String mealId;
  final String mealName;
  final String thumbUrl;
  final String day;
  final int servings;
  final String notes;
  final int rating;
  final bool done;
  final String mealType;
  const Plan({
    required this.id,
    required this.mealId,
    required this.mealName,
    required this.thumbUrl,
    required this.day,
    this.servings = 1,
    this.notes = '',
    this.rating = 1,
    this.done = false,
    this.mealType = "Обед",
  });
  factory Plan.fromJson(Map<String, dynamic> json) {
    return Plan(
      id: json["id"] as String? ?? "",
      mealId: json["mealId"] as String? ?? "",
      mealName: json["mealName"] as String? ?? "",
      thumbUrl: json["thumbUrl"] as String? ?? "",
      day: json["day"] as String? ?? "",
      servings: (json['servings'] as num?)?.toInt() ?? 1,
      notes: json["notes"] as String? ?? "",
      rating: (json['rating'] as num?)?.toInt() ?? 1,
      done: json["done"] as bool? ?? false,
      mealType: json["mealType"] as String? ?? "Обед",
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'mealId': mealId,
      'mealName': mealName,
      'thumbUrl': thumbUrl,
      'day': day,
      'servings': servings,
      'notes': notes,
      'rating': rating,
      'done': done,
      'mealType': mealType,
    };
  }
}
