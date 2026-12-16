import 'package:dio/dio.dart';

import 'ai_provider_registry.dart';
import 'secure_api_key_store.dart';
import '../domain/ai_provider.dart';

class ExaSearchResult {
  const ExaSearchResult({required this.title, required this.url, this.text, this.publishedDate});

  final String title;
  final String url;
  final String? text;
  final DateTime? publishedDate;

  factory ExaSearchResult.fromJson(Map<String, dynamic> json) => ExaSearchResult(
        title: (json['title'] as String?) ?? '',
        url: (json['url'] as String?) ?? '',
        text: json['text'] as String?,
        publishedDate: DateTime.tryParse((json['publishedDate'] as String?) ?? ''),
      );
}

class ExaSearchClient {
  ExaSearchClient({Dio? dio, SecureApiKeyStore? keyStore})
      : _dio = dio ?? Dio(),
        _keyStore = keyStore ?? SecureApiKeyStore();

  final Dio _dio;
  final SecureApiKeyStore _keyStore;

  Future<List<ExaSearchResult>> search({required String query, int numResults = 10, bool includeText = true}) async {
    final provider = AiProviderRegistry.byKind(AiProviderKind.exaSearch);
    final apiKey = await _keyStore.read(provider);
    if (apiKey == null || apiKey.isEmpty) {
      throw StateError('لم تتم إضافة مفتاح Exa Search بعد');
    }

    final response = await _dio.post<Map<String, dynamic>>(
      '${provider.defaultBaseUrl}/search',
      options: Options(headers: {'x-api-key': apiKey, 'Content-Type': 'application/json'}),
      data: {
        'query': query,
        'type': 'auto',
        'numResults': numResults.clamp(1, 100),
        if (includeText) 'contents': {'text': true},
      },
    );

    final results = response.data?['results'];
    if (results is! List) return const [];
    return results.whereType<Map<String, dynamic>>().map(ExaSearchResult.fromJson).toList(growable: false);
  }
}
