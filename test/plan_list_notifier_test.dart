import 'package:flutter_test/flutter_test.dart';
import 'package:trip_planner/features/plans/data/fake_plan_repository.dart';
import 'package:trip_planner/features/plans/models/plan.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';

void main() {
  test("PlanListNotifier add puts plan in the list", () async {
    final planNotifier = PlanListNotifier(repository: FakePlanRepository());
    const plan = Plan(
      id: '',
      mealId: '1',
      mealName: 'Test',
      thumbUrl: '',
      day: '2026-12-10',
    );
    await planNotifier.add(plan);
    expect(planNotifier.plans.length, 1);
    expect(planNotifier.error, isNull);
    expect(planNotifier.plans.first.mealName, 'Test');
  });
}
