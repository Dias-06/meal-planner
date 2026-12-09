import 'package:trip_planner/features/catalogue/models/meal.dart';

abstract class MealRepository {
  Future<List<Meal>> searchMeals(String query);
}
