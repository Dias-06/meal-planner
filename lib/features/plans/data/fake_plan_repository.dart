import 'package:trip_planner/features/plans/data/plan_repository.dart';
import 'package:trip_planner/features/plans/models/plan.dart';

class FakePlanRepository implements PlanRepository {
  final List<Plan> _plans = [];
  int _nextId = 1;

  @override
  Future<List<Plan>> getPlans() async {
    return List.of(_plans);
  }

  @override
  Future<Plan> addPlan(Plan plan) async {
    final saved = Plan(
      id: '${_nextId++}',
      mealId: plan.mealId,
      mealName: plan.mealName,
      thumbUrl: plan.thumbUrl,
      day: plan.day,
      servings: plan.servings,
      notes: plan.notes,
      rating: plan.rating,
      done: plan.done,
      mealType: plan.mealType,
    );
    _plans.add(saved);
    return saved;
  }

  @override
  Future<void> deletePlan(String id) async {
    _plans.removeWhere((p) => p.id == id);
  }
}
