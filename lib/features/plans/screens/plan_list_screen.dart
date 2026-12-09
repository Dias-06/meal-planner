import 'package:flutter/material.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';

class PlanListScreen extends StatelessWidget {
  const PlanListScreen({super.key, required this.notifier});

  final PlanListNotifier notifier;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My plan')),
      body: ListenableBuilder(
        listenable: notifier,
        builder: (context, child) {
          if (notifier.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (notifier.error != null) {
            return Center(child: Text('Ошибка: ${notifier.error}'));
          }
          if (notifier.plans.isEmpty) {
            return const Center(child: Text('Пока ничего не запланировано'));
          }
          return ListView.builder(
            itemCount: notifier.plans.length,
            itemBuilder: (context, index) {
              final plan = notifier.plans[index];
              return ListTile(
                leading: SizedBox(
                  width: 56,
                  height: 56,
                  child: plan.thumbUrl.isEmpty
                      ? const Icon(Icons.restaurant)
                      : Image.network(plan.thumbUrl, fit: BoxFit.cover),
                ),
                title: Text(plan.mealName),
                subtitle: Text('${plan.day} · порций: ${plan.servings}'),
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (context) => AlertDialog(
                        title: const Text('Удалить план?'),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(false),
                            child: const Text('Отмена'),
                          ),
                          TextButton(
                            onPressed: () => Navigator.of(context).pop(true),
                            child: const Text('Удалить'),
                          ),
                        ],
                      ),
                    );
                    if (ok == true) {
                      notifier.delete(plan.id);
                    }
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
