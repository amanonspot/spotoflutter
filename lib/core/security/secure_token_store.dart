import 'package:flutter_secure_storage/flutter_secure_storage.dart';

abstract class SecureStorageDriver {
  Future<void> write(String key, String value);
  Future<String?> read(String key);
  Future<void> delete(String key);
}

class FlutterSecureStorageDriver implements SecureStorageDriver {
  FlutterSecureStorageDriver([FlutterSecureStorage? storage])
      : _storage = storage ??
            const FlutterSecureStorage(
              aOptions: AndroidOptions(
                encryptedSharedPreferences: true,
              ),
              iOptions: IOSOptions(
                accessibility: KeychainAccessibility.first_unlock_this_device,
              ),
            );

  final FlutterSecureStorage _storage;

  @override
  Future<void> delete(String key) => _storage.delete(key: key);

  @override
  Future<String?> read(String key) => _storage.read(key: key);

  @override
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);
}

class SecureTokenStore {
  SecureTokenStore({SecureStorageDriver? storageDriver})
      : _storageDriver = storageDriver ?? FlutterSecureStorageDriver();

  static const String _tokenKey = 'auth_token';
  final SecureStorageDriver _storageDriver;

  Future<void> writeToken(String token) =>
      _storageDriver.write(_tokenKey, token.trim());

  Future<String?> readToken() => _storageDriver.read(_tokenKey);

  Future<void> clearToken() => _storageDriver.delete(_tokenKey);
}
