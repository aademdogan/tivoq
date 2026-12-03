import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Kimlik token'larını işletim sisteminin güvenli deposunda (Keychain / Keystore) tutar.
/// Token'lar asla SharedPreferences'a veya loglara yazılmaz.
class TokenStorage {
  TokenStorage(this._storage);

  static const String _accessTokenKey = 'tivoq.access_token';

  final FlutterSecureStorage _storage;

  Future<String?> readAccessToken() => _storage.read(key: _accessTokenKey);

  Future<void> writeAccessToken(String token) => _storage.write(key: _accessTokenKey, value: token);

  Future<void> clear() => _storage.delete(key: _accessTokenKey);
}

final tokenStorageProvider = Provider<TokenStorage>(
  (ref) => TokenStorage(const FlutterSecureStorage()),
);
