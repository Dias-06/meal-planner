import 'dart:convert';
import 'dart:io';

import 'package:trip_planner/features/plans/data/plan_repository.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/plans/models/plan.dart';
import 'package:http/http.dart' as http;

class HttpPlanRepository implements PlanRepository {
  static const _baseUrl =
      'https://6b13d4e9fcefbeb981f40f96.mockapi.io/api/v1/meals';
  @override
  Future<Plan> addPlan(Plan plan) async {
    try {
      final response = await http.post(
        Uri.parse(_baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(plan.toJson()),
      );
      if (response.statusCode != 201) {
        throw ServerException(statusCode: response.statusCode);
      }
      print(response.statusCode);
      return Plan.fromJson(jsonDecode(response.body) as Map<String, dynamic>);
    } on SocketException {
      throw NetworkException();
    }
  }

  @override
  Future<List<Plan>> getPlans() async {
    try {
      final response = await http.get(Uri.parse(_baseUrl));
      if (response.statusCode != 200) {
        throw ServerException(statusCode: response.statusCode);
      }
      final plans = jsonDecode(response.body) as List? ?? [];
      final plansList = plans
          .map((item) => Plan.fromJson(item as Map<String, dynamic>))
          .toList();
      return plansList;
    } on SocketException {
      throw NetworkException();
    }
  }

  @override
  Future<void> deletePlan(String id) async {
    try {
      final response = await http.delete(Uri.parse('$_baseUrl/$id'));
      if (response.statusCode != 200) {
        throw ServerException(statusCode: response.statusCode);
      }
    } on SocketException {
      throw NetworkException();
    }
  }
}
