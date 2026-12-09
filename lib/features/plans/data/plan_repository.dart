import 'package:trip_planner/features/plans/models/plan.dart';

abstract class PlanRepository {
  Future<List<Plan>> getPlans();
  Future<Plan> addPlan(Plan plan);
  Future<void> deletePlan(String id);
}
