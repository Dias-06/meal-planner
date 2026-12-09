import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:trip_planner/features/auth/data/token_storage.dart';

class SecureTokenStorage implements TokenStorage {
  static const _key = 'auth_token';
  final _storage = const FlutterSecureStorage();

  @override
  Future<String?> read() => _storage.read(key: _key);

  @override
  Future<void> save(String token) => _storage.write(key: _key, value: token);

  @override
  Future<void> clear() => _storage.delete(key: _key);
}
