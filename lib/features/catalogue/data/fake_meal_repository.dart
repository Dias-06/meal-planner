import 'package:trip_planner/features/catalogue/data/meal_repository.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';

class FakeMealRepository implements MealRepository {
  static const _meals = [
    Meal(
      id: '1',
      name: 'Test Pasta',
      category: 'Pasta',
      area: 'Italian',
      thumbUrl: '',
      instructions: 'Boil pasta. Add sauce. Serve.',
    ),
    Meal(
      id: '2',
      name: 'Test Soup',
      category: 'Starter',
      area: 'French',
      thumbUrl: '',
      instructions: 'Heat broth. Add vegetables. Serve hot.',
    ),
  ];

  @override
  Future<List<Meal>> searchMeals(String query) async {
    return _meals
        .where((m) => m.name.toLowerCase().contains(query.toLowerCase()))
        .toList();
  }
}
