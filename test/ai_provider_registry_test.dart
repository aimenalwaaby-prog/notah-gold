import 'package:flutter_test/flutter_test.dart';
import 'package:notah_gold/features/ai_assistant/data/ai_provider_registry.dart';
import 'package:notah_gold/features/ai_assistant/domain/ai_provider.dart';

void main() {
  test('detects supported provider prefixes without storing the key', () {
    expect(AiProviderRegistry.detect('gsk_example').kind, AiProviderKind.groq);
    expect(AiProviderRegistry.detect('sk-or-example').kind, AiProviderKind.openRouter);
    expect(AiProviderRegistry.detect('sk-di-example').kind, AiProviderKind.deepInfra);
    expect(AiProviderRegistry.detect('nvapi-example').kind, AiProviderKind.nvidia);
    expect(AiProviderRegistry.detect('r8_example').kind, AiProviderKind.replicate);
    expect(AiProviderRegistry.detect('unknown-example').kind, AiProviderKind.custom);
    expect(AiProviderRegistry.byKind(AiProviderKind.exaSearch).defaultBaseUrl, 'https://api.exa.ai');
    expect(AiProviderRegistry.byKind(AiProviderKind.exaSearch).category, AiProviderCategory.search);
  });

  test('catalog contains both OpenAI-compatible and native providers', () {
    expect(AiProviderRegistry.definitions.any((item) => item.openAiCompatible), isTrue);
    expect(AiProviderRegistry.definitions.any((item) => !item.openAiCompatible), isTrue);
  });

  test('search provider is separated from model providers', () {
    final modelProviders = AiProviderRegistry.definitions.where((item) => item.category == AiProviderCategory.model);
    final searchProviders = AiProviderRegistry.definitions.where((item) => item.category == AiProviderCategory.search);
    expect(modelProviders.any((item) => item.kind == AiProviderKind.exaSearch), isFalse);
    expect(searchProviders.map((item) => item.kind), contains(AiProviderKind.exaSearch));
  });
}
