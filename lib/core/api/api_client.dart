import 'dart:convert';

import 'package:http/http.dart' as http;

class ApiClient {
  static const String baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  Future<dynamic> searchMeals(String query) async {
    final url = Uri.parse('$baseUrl/search.php?s=$query');
  }
}
