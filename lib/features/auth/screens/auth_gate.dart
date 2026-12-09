import 'package:flutter/material.dart';
import 'package:trip_planner/features/auth/screens/login_screen.dart';
import 'package:trip_planner/features/auth/state/auth_notifier.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key, required this.auth, required this.signedIn});

  final AuthNotifier auth;
  final Widget signedIn;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: auth,
      builder: (context, child) {
        switch (auth.status) {
          case AuthStatus.unknown:
            return const Scaffold(
              body: Center(child: CircularProgressIndicator()),
            );
          case AuthStatus.signedOut:
            return LoginScreen(auth: auth);
          case AuthStatus.signedIn:
            return signedIn;
        }
      },
    );
  }
}
