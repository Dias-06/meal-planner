import 'dart:async';

import 'package:flutter/material.dart';
import 'package:trip_planner/features/auth/state/auth_notifier.dart';
import 'package:trip_planner/features/catalogue/screens/meal_detail_screen.dart';
import 'package:trip_planner/features/catalogue/state/meal_list_notifier.dart';
import 'package:trip_planner/features/plans/screens/plan_list_screen.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';
import 'package:trip_planner/features/settings/settings_screen.dart';
import 'package:trip_planner/features/settings/theme_notifier.dart';

class MealListScreen extends StatelessWidget {
  final PlanListNotifier planNotifier;
  final ThemeNotifier themeNotifier;
  final AuthNotifier authNotifier;
  const MealListScreen({
    super.key,
    required this.notifier,
    required this.planNotifier,
    required this.authNotifier,
    required this.themeNotifier,
  });
  final MealListNotifier notifier;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Recipes'),
        actions: [
          IconButton(
            icon: const Icon(Icons.list_alt),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => PlanListScreen(notifier: planNotifier),
                ),
              );
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => SettingsScreen(
                    themeNotifier: themeNotifier,
                    authNotifier: authNotifier,
                  ),
                ),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Search recipes',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: notifier.onQueryChanged,
            ),
          ),
          Expanded(
            child: ListenableBuilder(
              listenable: notifier,
              builder: (context, child) {
                if (notifier.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (notifier.error != null) {
                  return Center(child: Text('Ошибка: ${notifier.error}'));
                }
                if (notifier.meals.isEmpty) {
                  return const Center(child: Text('Ничего не найдено'));
                }
                return ListView.builder(
                  itemCount: notifier.meals.length,
                  itemBuilder: (context, index) {
                    final meal = notifier.meals[index];
                    return ListTile(
                      leading: SizedBox(
                        width: 56,
                        height: 56,
                        child: meal.thumbUrl.isEmpty
                            ? const Icon(Icons.restaurant)
                            : Image.network(meal.thumbUrl, fit: BoxFit.cover),
                      ),
                      title: Text(meal.name),
                      subtitle: Text('${meal.category} · ${meal.area}'),
                      onTap: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => MealDetailScreen(
                              meal: meal,
                              planNotifier: planNotifier,
                            ),
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
