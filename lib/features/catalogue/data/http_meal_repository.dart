import 'dart:io';

import 'package:trip_planner/features/catalogue/data/meal_repository.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

class HttpMealRepository implements MealRepository {
  @override
  Future<List<Meal>> searchMeals(String query) async {
    try {
      final data = await http.get(
        Uri.parse(
          'https://www.themealdb.com/api/json/v1/1/search.php?s=$query',
        ),
      );
      if (data.statusCode != 200) {
        throw ServerException(statusCode: data.statusCode);
      }
      final list = jsonDecode(data.body)['meals'] as List? ?? [];
      final listMeal = list
          .map((item) => Meal.fromJson(item as Map<String, dynamic>))
          .toList();
      return listMeal;
    } on SocketException {
      throw NetworkException();
    }
  }
}
