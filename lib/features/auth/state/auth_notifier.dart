import 'package:flutter/foundation.dart';
import 'package:trip_planner/features/auth/data/token_storage.dart';

enum AuthStatus { unknown, signedOut, signedIn }

class AuthNotifier extends ChangeNotifier {
  AuthNotifier({required this.storage});

  final TokenStorage storage;
  AuthStatus status = AuthStatus.unknown;

  Future<void> restore() async {
    final token = await storage.read();
    status = token == null ? AuthStatus.signedOut : AuthStatus.signedIn;
    notifyListeners();
  }

  Future<void> signIn(String email, String password) async {
    await storage.save('fake-token');
    status = AuthStatus.signedIn;
    notifyListeners();
  }

  Future<void> signOut() async {
    await storage.clear();
    status = AuthStatus.signedOut;
    notifyListeners();
  }
}
