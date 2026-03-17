import 'package:flutter_test/flutter_test.dart';
import 'package:spoto/core/security/secure_token_store.dart';

class _MemoryStorageDriver implements SecureStorageDriver {
  final Map<String, String> _storage = <String, String>{};

  @override
  Future<void> delete(String key) async {
    _storage.remove(key);
  }

  @override
  Future<String?> read(String key) async => _storage[key];

  @override
  Future<void> write(String key, String value) async {
    _storage[key] = value;
  }
}

void main() {
  test('writes reads and clears token through secure store interface', () async {
    final store = SecureTokenStore(storageDriver: _MemoryStorageDriver());

    await store.writeToken('abc-token');
    expect(await store.readToken(), 'abc-token');

    await store.clearToken();
    expect(await store.readToken(), isNull);
  });
}
