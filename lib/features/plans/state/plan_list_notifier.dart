import 'package:flutter/foundation.dart';
import 'package:trip_planner/core/api/api_exception.dart';
import 'package:trip_planner/features/plans/data/http_plan_repository.dart.dart';
import 'package:trip_planner/features/plans/data/plan_repository.dart';
import 'package:trip_planner/features/plans/models/plan.dart';

class PlanListNotifier extends ChangeNotifier {
  List<Plan> plans = [];
  final PlanRepository repository;
  PlanListNotifier({required this.repository});
  ApiException? error = null;
  bool isLoading = false;
  Future<void> load() async {
    isLoading = true;
    error = null;
    notifyListeners();
    try {
      plans = await repository.getPlans();
      notifyListeners();
    } on ApiException catch (e) {
      error = e;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> add(Plan plan) async {
    error = null;
    notifyListeners();
    try {
      final added = await repository.addPlan(plan);
      plans = [...plans, added];
      notifyListeners();
    } on ApiException catch (e) {
      error = e;
      notifyListeners();
    }
  }

  Future<void> delete(String id) async {
    try {
      await repository.deletePlan(id);
      plans = plans.where((p) => p.id != id).toList();
      notifyListeners();
    } on ApiException catch (e) {
      error = e;
      notifyListeners();
    }
  }
}
