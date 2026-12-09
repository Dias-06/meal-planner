import 'package:flutter/material.dart';
import 'package:trip_planner/features/catalogue/models/meal.dart';
import 'package:trip_planner/features/plans/screens/add_plan_screen.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({
    super.key,
    required this.meal,
    required this.planNotifier,
  });
  final Meal meal;
  final PlanListNotifier planNotifier;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(meal.name)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (meal.thumbUrl.isNotEmpty) Image.network(meal.thumbUrl),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) =>
                        AddPlanScreen(meal: meal, planNotifier: planNotifier),
                  ),
                );
              },
              child: const Text('Добавить в план'),
            ),
            Text('${meal.category} · ${meal.area}'),
            const SizedBox(height: 16),
            Text(meal.instructions),
          ],
        ),
      ),
    );
  }
}
