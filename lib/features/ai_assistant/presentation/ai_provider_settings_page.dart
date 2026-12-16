import 'package:flutter/material.dart';

import '../../../core/theme/app_theme.dart';
import '../data/ai_provider_registry.dart';
import '../data/secure_api_key_store.dart';
import '../domain/ai_provider.dart';

class AiProviderSettingsPage extends StatefulWidget {
  const AiProviderSettingsPage({super.key, this.category = AiProviderCategory.model});

  final AiProviderCategory category;

  @override
  State<AiProviderSettingsPage> createState() => _AiProviderSettingsPageState();
}

class _AiProviderSettingsPageState extends State<AiProviderSettingsPage> {
  final _store = SecureApiKeyStore();
  final _configured = <String>{};

  @override
  void initState() {
    super.initState();
    _loadConfiguredProviders();
  }

  Future<void> _loadConfiguredProviders() async {
    final configured = <String>{};
    for (final provider in AiProviderRegistry.definitions) {
      if (await _store.has(provider)) configured.add(provider.storageId);
    }
    if (mounted) setState(() => _configured.addAll(configured));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.category == AiProviderCategory.search ? 'مزودات البحث' : 'مزودات الذكاء الاصطناعي')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                const Icon(Icons.lock_outline, color: AppTheme.gold),
                const SizedBox(width: 12),
                Expanded(child: Text('المفاتيح تُحفظ في التخزين الآمن للجهاز ولا تظهر كاملة بعد الحفظ. الاتصال بمزود خارجي يرسل البيانات اللازمة إليه وفق إعداداتك.', style: Theme.of(context).textTheme.bodyMedium)),
              ]),
            ),
          ),
          const SizedBox(height: 16),
          ...AiProviderRegistry.definitions.where((provider) => provider.category == widget.category).map(_providerTile),
        ],
      ),
    );
  }

  Widget _providerTile(AiProviderDefinition provider) {
    final saved = _configured.contains(provider.storageId);
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(provider.openAiCompatible ? Icons.forum_outlined : Icons.extension_outlined, color: AppTheme.gold),
        title: Text(provider.name),
        subtitle: Text(saved ? 'مفتاح محفوظ بأمان' : provider.description),
        trailing: saved ? IconButton(icon: const Icon(Icons.delete_outline), tooltip: 'حذف المفتاح', onPressed: () => _remove(provider)) : const Icon(Icons.chevron_left),
        onTap: () => _edit(provider),
      ),
    );
  }

  Future<void> _edit(AiProviderDefinition provider) async {
    final controller = TextEditingController();
    if (!mounted) return;
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('إضافة مفتاح ${provider.name}'),
        content: TextField(controller: controller, autofocus: true, obscureText: true, autocorrect: false, enableSuggestions: false, decoration: const InputDecoration(labelText: 'API key', hintText: 'يُحفظ محليًا ولا يُرفع إلى GitHub')),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')), FilledButton(onPressed: () => Navigator.pop(context, controller.text), child: const Text('حفظ'))],
      ),
    );
    controller.dispose();
    if (result == null || result.trim().isEmpty) return;
    await _store.save(provider, result);
    if (mounted) setState(() => _configured.add(provider.storageId));
  }

  Future<void> _remove(AiProviderDefinition provider) async {
    await _store.delete(provider);
    if (mounted) setState(() => _configured.remove(provider.storageId));
  }
}
