import '../domain/ai_provider.dart';

class AiProviderRegistry {
  static const definitions = <AiProviderDefinition>[
    AiProviderDefinition(
      kind: AiProviderKind.groq,
      name: 'Groq',
      description: 'واجهة OpenAI-compatible للاستدلال السريع.',
      keyPrefix: 'gsk_',
      defaultBaseUrl: 'https://api.groq.com/openai/v1',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.openRouter,
      name: 'OpenRouter',
      description: 'بوابة متعددة النماذج مع واجهة موحدة.',
      keyPrefix: 'sk-or-',
      defaultBaseUrl: 'https://openrouter.ai/api/v1',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.huggingFace,
      name: 'Hugging Face',
      description: 'Inference Providers للنماذج المفتوحة.',
      keyPrefix: 'hf_',
      defaultBaseUrl: 'https://router.huggingface.co/v1',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.mistral,
      name: 'Mistral',
      description: 'نماذج Mistral عبر واجهة المحادثة.',
      keyPrefix: 'mstrl_',
      defaultBaseUrl: 'https://api.mistral.ai/v1',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.deepInfra,
      name: 'DeepInfra',
      description: 'استضافة نماذج مفتوحة عبر واجهة متوافقة.',
      keyPrefix: 'sk-di-',
      defaultBaseUrl: 'https://api.deepinfra.com/v1/openai',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.nvidia,
      name: 'NVIDIA NIM',
      description: 'نماذج NVIDIA عبر API الاستدلال السحابي.',
      keyPrefix: 'nvapi-',
      defaultBaseUrl: 'https://integrate.api.nvidia.com/v1',
      openAiCompatible: true,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.replicate,
      name: 'Replicate',
      description: 'تشغيل نماذج بإصدارات وتنبؤات؛ ليس Chat Completions مباشرًا.',
      keyPrefix: 'r8_',
      defaultBaseUrl: 'https://api.replicate.com/v1',
      openAiCompatible: false,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.fal,
      name: 'fal.ai',
      description: 'تشغيل نماذج fal عبر مسارات النماذج.',
      keyPrefix: 'fal_sk_',
      defaultBaseUrl: 'https://fal.run',
      openAiCompatible: false,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.exaSearch,
      category: AiProviderCategory.search,
      name: 'Exa Search',
      description: 'بحث ويب مخصص للوكلاء مع استخراج المحتوى عند الطلب.',
      keyPrefix: null,
      defaultBaseUrl: 'https://api.exa.ai',
      openAiCompatible: false,
      requiresModelOrVersion: false,
    ),
    AiProviderDefinition(
      kind: AiProviderKind.custom,
      name: 'مزود مخصص',
      description: 'للمفاتيح غير المعروفة أو أي API متوافق مع OpenAI.',
      keyPrefix: null,
      defaultBaseUrl: null,
      openAiCompatible: true,
    ),
  ];

  static AiProviderDefinition byKind(AiProviderKind kind) => definitions.firstWhere((item) => item.kind == kind);

  static AiProviderDefinition detect(String apiKey) {
    final trimmed = apiKey.trim();
    for (final definition in definitions) {
      final prefix = definition.keyPrefix;
      if (prefix != null && trimmed.startsWith(prefix)) return definition;
    }
    return byKind(AiProviderKind.custom);
  }
}
