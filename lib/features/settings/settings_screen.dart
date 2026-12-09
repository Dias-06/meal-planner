import 'package:flutter/material.dart';
import 'package:trip_planner/features/auth/state/auth_notifier.dart';
import 'package:trip_planner/features/settings/theme_notifier.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({
    super.key,
    required this.themeNotifier,
    required this.authNotifier,
  });

  final ThemeNotifier themeNotifier;
  final AuthNotifier authNotifier;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Dark mode'),
            value: isDark,
            onChanged: themeNotifier.setDark,
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign out'),
            onTap: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
              authNotifier.signOut();
            },
          ),
        ],
      ),
    );
  }
}
