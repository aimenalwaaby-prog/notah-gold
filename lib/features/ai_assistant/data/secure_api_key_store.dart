import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../domain/ai_provider.dart';

class SecureApiKeyStore {
  SecureApiKeyStore({FlutterSecureStorage? storage}) : _storage = storage ?? const FlutterSecureStorage();

  static const _prefix = 'notah_gold.ai.api_key.';
  final FlutterSecureStorage _storage;

  Future<void> save(AiProviderDefinition provider, String apiKey) async {
    final value = apiKey.trim();
    if (value.isEmpty) throw ArgumentError.value(apiKey, 'apiKey', 'لا يمكن حفظ مفتاح فارغ');
    await _storage.write(key: '$_prefix${provider.storageId}', value: value);
  }

  Future<String?> read(AiProviderDefinition provider) => _storage.read(key: '$_prefix${provider.storageId}');

  Future<void> delete(AiProviderDefinition provider) => _storage.delete(key: '$_prefix${provider.storageId}');

  Future<bool> has(AiProviderDefinition provider) async => (await read(provider)) != null;
}
