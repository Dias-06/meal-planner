import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/catalogue/data/meal_repository.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';

class MealListNotifier extends ChangeNotifier {
  List<Meal> meals = [];
  final MealRepository repository;
  bool isLoading = false;
  ApiException? error = null;
  MealListNotifier({required this.repository});
  Timer? _debounce;
  void onQueryChanged(String text) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      search(text);
    });
  }

  Future<void> search(String query) async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      meals = await repository.searchMeals(query);
    } on ApiException catch (e) {
      error = e;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _debounce?.cancel();
    super.dispose();
  }
}
