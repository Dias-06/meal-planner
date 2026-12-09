import 'package:trip_planner/features/auth/data/token_storage.dart';

class FakeTokenStorage implements TokenStorage {
  String? _token;
  @override
  Future<String?> read() async {
    return _token;
  }

  @override
  Future<void> save(String token) async {
    _token = token;
  }

  @override
  Future<void> clear() async {
    _token = null;
  }
}
