import 'package:flutter_test/flutter_test.dart';
import 'package:trip_planner/features/plans/data/fake_plan_repository.dart';
import 'package:trip_planner/features/plans/models/plan.dart';

void main() {
  test('FakePlanRepository adds and deletes a plan', () async {
    final repo = FakePlanRepository();
    const plan = Plan(
      id: '',
      mealId: '1',
      mealName: 'Test',
      thumbUrl: '',
      day: '2026-12-10',
    );

    final saved = await repo.addPlan(plan);
    expect(saved.id, '1');
    expect((await repo.getPlans()).length, 1);

    await repo.deletePlan(saved.id);
    expect(await repo.getPlans(), isEmpty);
  });
}
