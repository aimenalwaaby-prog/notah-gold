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
  });

  test('catalog contains both OpenAI-compatible and native providers', () {
    expect(AiProviderRegistry.definitions.any((item) => item.openAiCompatible), isTrue);
    expect(AiProviderRegistry.definitions.any((item) => !item.openAiCompatible), isTrue);
  });
}
