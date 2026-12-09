import 'package:flutter/material.dart';
import 'package:trip_planner/features/auth/data/fake_token_storage.dart';
import 'package:trip_planner/features/auth/data/secure_token_storage.dart';
import 'package:trip_planner/features/auth/data/token_storage.dart';
import 'package:trip_planner/features/auth/screens/auth_gate.dart';
import 'package:trip_planner/features/auth/state/auth_notifier.dart';
import 'package:trip_planner/features/catalogue/data/fake_meal_repository.dart';
import 'package:trip_planner/features/catalogue/data/http_meal_repository.dart';
import 'package:trip_planner/features/catalogue/screens/meal_list_screen.dart';
import 'package:trip_planner/features/catalogue/state/meal_list_notifier.dart';
import 'package:trip_planner/features/plans/data/fake_plan_repository.dart';
import 'package:trip_planner/features/plans/data/http_plan_repository.dart.dart';
import 'package:trip_planner/features/plans/state/plan_list_notifier.dart';
import 'package:trip_planner/features/settings/theme_notifier.dart';

void main() {
  final themeNotifier = ThemeNotifier();
  WidgetsFlutterBinding.ensureInitialized();
  const useFakes = bool.fromEnvironment('USE_FAKES');
  final mealRepository = useFakes ? FakeMealRepository() : HttpMealRepository();
  final planRepository = useFakes ? FakePlanRepository() : HttpPlanRepository();
  final tokenStorage = useFakes ? FakeTokenStorage() : SecureTokenStorage();
  final authNotifier = AuthNotifier(storage: tokenStorage);
  authNotifier.restore();
  final mealNotifier = MealListNotifier(repository: mealRepository);
  final planNotifier = PlanListNotifier(repository: planRepository);
  planNotifier.load();
  mealNotifier.search(useFakes ? '' : 'chicken');
  runApp(
    MyApp(
      mealNotifier: mealNotifier,
      planNotifier: planNotifier,
      authNotifier: authNotifier,
      themeNotifier: themeNotifier,
    ),
  );
}

class MyApp extends StatelessWidget {
  final MealListNotifier mealNotifier;
  final PlanListNotifier planNotifier;
  final AuthNotifier authNotifier;
  final ThemeNotifier themeNotifier;
  const MyApp({
    super.key,
    required this.mealNotifier,
    required this.planNotifier,
    required this.authNotifier,
    required this.themeNotifier,
  });
  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: themeNotifier,
      builder: (context, child) {
        return MaterialApp(
          title: 'Meal planner',
          theme: ThemeData(
            colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          ),
          darkTheme: ThemeData(
            colorScheme: ColorScheme.fromSeed(
              seedColor: Colors.deepPurple,
              brightness: Brightness.dark,
            ),
          ),
          themeMode: themeNotifier.mode,
          home: AuthGate(
            auth: authNotifier,
            signedIn: MealListScreen(
              notifier: mealNotifier,
              planNotifier: planNotifier,
              authNotifier: authNotifier,
              themeNotifier: themeNotifier,
            ),
          ),
        );
      },
    );
  }
}
