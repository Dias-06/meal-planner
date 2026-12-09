import 'package:flutter_test/flutter_test.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';

void main() {
  test('Meal.fromJson handles null category', () {
    final json = {'idMeal': '1', 'strMeal': 'Test'};
    final res = Meal.fromJson(json);
    expect("", res.category);
  });
}
