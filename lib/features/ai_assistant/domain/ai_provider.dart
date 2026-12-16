enum AiProviderCategory { model, search }

enum AiProviderKind {
  groq,
  openRouter,
  huggingFace,
  mistral,
  deepInfra,
  nvidia,
  replicate,
  fal,
  exaSearch,
  custom,
}

class AiProviderDefinition {
  const AiProviderDefinition({
    required this.kind,
    this.category = AiProviderCategory.model,
    required this.name,
    required this.description,
    required this.keyPrefix,
    required this.defaultBaseUrl,
    required this.openAiCompatible,
    this.requiresModelOrVersion = true,
  });

  final AiProviderKind kind;
  final AiProviderCategory category;
  final String name;
  final String description;
  final String? keyPrefix;
  final String? defaultBaseUrl;
  final bool openAiCompatible;
  final bool requiresModelOrVersion;

  String get storageId => kind.name;
}
