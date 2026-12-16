import 'package:flutter/material.dart';

import 'core/theme/app_theme.dart';
import 'features/ai_assistant/presentation/ai_provider_settings_page.dart';
import 'features/ai_assistant/domain/ai_provider.dart';
import 'shared/models/work_models.dart';

class NotahGoldApp extends StatefulWidget {
  const NotahGoldApp({super.key});

  @override
  State<NotahGoldApp> createState() => _NotahGoldAppState();
}

class _NotahGoldAppState extends State<NotahGoldApp> {
  ThemeMode _mode = ThemeMode.dark;
  int _selected = 0;
  final notes = <NoteItem>[
    NoteItem(title: 'مرحبًا بك في نوتة جولد', preview: 'مساحة واحدة لأفكارك ومهامك ومشاريعك.', pinned: true),
    NoteItem(title: 'أفكار الأسبوع', preview: 'راجع الأهداف الصغيرة التي تريد إنجازها هذا الأسبوع.'),
  ];
  final tasks = <TaskItem>[
    TaskItem(title: 'استكشاف لوحة التحكم', priority: 'عالية'),
    TaskItem(title: 'إضافة أول ملاحظة شخصية'),
    TaskItem(title: 'تحديد أهداف الأسبوع'),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notah Gold',
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: _mode,
      locale: const Locale('ar'),
      home: Directionality(
        textDirection: TextDirection.rtl,
        child: _Shell(
          selected: _selected,
          onSelect: (value) => setState(() => _selected = value),
          notes: notes,
          tasks: tasks,
          isDark: _mode == ThemeMode.dark,
          onToggleTheme: () => setState(() => _mode = _mode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark),
          onAddNote: _addNote,
          onAddTask: _addTask,
        ),
      ),
    );
  }

  void _addNote(String title, String body) {
    setState(() => notes.insert(0, NoteItem(title: title, preview: body)));
  }

  void _addTask(String title) {
    setState(() => tasks.insert(0, TaskItem(title: title)));
  }
}

class _Shell extends StatelessWidget {
  const _Shell({required this.selected, required this.onSelect, required this.notes, required this.tasks, required this.isDark, required this.onToggleTheme, required this.onAddNote, required this.onAddTask});
  final int selected;
  final ValueChanged<int> onSelect;
  final List<NoteItem> notes;
  final List<TaskItem> tasks;
  final bool isDark;
  final VoidCallback onToggleTheme;
  final void Function(String, String) onAddNote;
  final ValueChanged<String> onAddTask;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _Dashboard(notes: notes, tasks: tasks, onSelect: onSelect),
      _NotesPage(notes: notes, onAddNote: onAddNote),
      _TasksPage(tasks: tasks, onAddTask: onAddTask),
      const _PlaceholderPage(icon: Icons.calendar_month_rounded, title: 'التقويم', message: 'ستصل هنا مواعيدك وتذكيراتك في المرحلة التالية.'),
      _SettingsPage(isDark: isDark, onToggleTheme: onToggleTheme),
    ];
    return Scaffold(
      body: SafeArea(child: Row(children: [
        NavigationRail(
          selectedIndex: selected,
          onDestinationSelected: onSelect,
          extended: MediaQuery.sizeOf(context).width > 850,
          backgroundColor: Theme.of(context).colorScheme.surface,
          indicatorColor: AppTheme.gold.withOpacity(0.2),
          leading: Padding(padding: const EdgeInsets.symmetric(vertical: 18), child: _Logo(compact: MediaQuery.sizeOf(context).width <= 850)),
          destinations: const [
            NavigationRailDestination(icon: Icon(Icons.grid_view_rounded), label: Text('الرئيسية')),
            NavigationRailDestination(icon: Icon(Icons.sticky_note_2_outlined), label: Text('الملاحظات')),
            NavigationRailDestination(icon: Icon(Icons.check_circle_outline), label: Text('المهام')),
            NavigationRailDestination(icon: Icon(Icons.calendar_month_outlined), label: Text('التقويم')),
            NavigationRailDestination(icon: Icon(Icons.settings_outlined), label: Text('الإعدادات')),
          ],
        ),
        Expanded(child: AnimatedSwitcher(duration: const Duration(milliseconds: 250), child: pages[selected])),
      ])),
    );
  }
}

class _Dashboard extends StatelessWidget {
  const _Dashboard({required this.notes, required this.tasks, required this.onSelect});
  final List<NoteItem> notes;
  final List<TaskItem> tasks;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final done = tasks.where((task) => task.done).length;
    return _PageLayout(title: 'صباح الخير', subtitle: 'مساحتك الهادئة للتفكير والإنجاز.', child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Wrap(spacing: 14, runSpacing: 14, children: [
        _StatCard(icon: Icons.sticky_note_2_rounded, label: 'الملاحظات', value: '${notes.length}', color: AppTheme.gold),
        _StatCard(icon: Icons.task_alt_rounded, label: 'المهام المنجزة', value: '$done / ${tasks.length}', color: Colors.teal),
        const _StatCard(icon: Icons.auto_awesome_rounded, label: 'مساحة العمل', value: 'محلي أولًا', color: Colors.deepPurple),
      ]),
      const SizedBox(height: 28),
      Text('الوصول السريع', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      Wrap(spacing: 12, runSpacing: 12, children: [
        _QuickAction(icon: Icons.add_rounded, label: 'ملاحظة جديدة', onTap: () => onSelect(1)),
        _QuickAction(icon: Icons.add_task_rounded, label: 'مهمة جديدة', onTap: () => onSelect(2)),
        _QuickAction(icon: Icons.calendar_today_rounded, label: 'موعد جديد', onTap: () => onSelect(3)),
      ]),
      const SizedBox(height: 28),
      Text('آخر الملاحظات', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
      const SizedBox(height: 14),
      ...notes.take(3).map((note) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _NoteTile(note: note))),
    ]));
  }
}

class _NotesPage extends StatelessWidget {
  const _NotesPage({required this.notes, required this.onAddNote});
  final List<NoteItem> notes;
  final void Function(String, String) onAddNote;
  @override
  Widget build(BuildContext context) => _PageLayout(title: 'الملاحظات', subtitle: 'التقط أفكارك قبل أن تتبخر.', actions: [IconButton(onPressed: () => _showNoteDialog(context, onAddNote), icon: const Icon(Icons.add_rounded))], child: Column(children: [
    TextField(decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'ابحث في ملاحظاتك...'), onChanged: (_) {}),
    const SizedBox(height: 18),
    ...notes.map((note) => Padding(padding: const EdgeInsets.only(bottom: 10), child: _NoteTile(note: note))),
  ]));
}

class _TasksPage extends StatefulWidget {
  const _TasksPage({required this.tasks, required this.onAddTask});
  final List<TaskItem> tasks;
  final ValueChanged<String> onAddTask;
  @override State<_TasksPage> createState() => _TasksPageState();
}
class _TasksPageState extends State<_TasksPage> {
  @override
  Widget build(BuildContext context) {
    return _PageLayout(
      title: 'المهام',
      subtitle: 'خطوة صغيرة كل يوم تصنع فرقًا كبيرًا.',
      actions: [IconButton(onPressed: () => _showTaskDialog(context, widget.onAddTask), icon: const Icon(Icons.add_rounded))],
      child: Column(
        children: widget.tasks.map((task) => Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: CheckboxListTile(
            value: task.done,
            onChanged: (value) => setState(() => task.done = value ?? false),
            title: Text(task.title, style: TextStyle(decoration: task.done ? TextDecoration.lineThrough : null)),
            subtitle: Text('أولوية ${task.priority}'),
            secondary: Icon(task.priority == 'عالية' ? Icons.flag : Icons.low_priority, color: task.priority == 'عالية' ? Colors.redAccent : AppTheme.gold),
          ),
        )).toList(),
      ),
    );
  }
}

class _SettingsPage extends StatelessWidget {
  const _SettingsPage({required this.isDark, required this.onToggleTheme});
  final bool isDark;
  final VoidCallback onToggleTheme;
  @override
  Widget build(BuildContext context) {
    return _PageLayout(
      title: 'الإعدادات',
      subtitle: 'خصّص تجربتك واحفظ بياناتك تحت سيطرتك.',
      child: Card(
        child: Column(
          children: [
            SwitchListTile(value: isDark, onChanged: (_) => onToggleTheme(), title: const Text('الوضع الليلي'), subtitle: const Text('مظهر مريح للعين في الإضاءة المنخفضة'), secondary: const Icon(Icons.dark_mode_outlined)),
            const Divider(height: 1),
            ListTile(leading: const Icon(Icons.auto_awesome_outlined), title: const Text('مزودات الذكاء الاصطناعي'), subtitle: const Text('أضف مفتاحك أو استخدم مزودًا مخصصًا'), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiProviderSettingsPage()))),
            ListTile(leading: const Icon(Icons.travel_explore_outlined), title: const Text('مزودات البحث'), subtitle: const Text('Exa ومزودات البحث المستقبلية'), onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const AiProviderSettingsPage(category: AiProviderCategory.search)))),
            const Divider(height: 1),
            const ListTile(leading: Icon(Icons.shield_outlined), title: Text('الخصوصية أولًا'), subtitle: Text('البيانات الأساسية محلية في جهازك')),
            const ListTile(leading: Icon(Icons.info_outline), title: Text('حول Notah Gold'), subtitle: Text('الإصدار التأسيسي 0.1.0 · GPL-3.0-or-later')),
          ],
        ),
      ),
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({required this.icon, required this.title, required this.message});
  final IconData icon; final String title; final String message;
  @override
  Widget build(BuildContext context) => _PageLayout(title: title, subtitle: 'قريبًا في مساحة العمل الذهبية.', child: Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, size: 72, color: AppTheme.gold), const SizedBox(height: 18), Text(message, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleMedium)])));
}

class _PageLayout extends StatelessWidget {
  const _PageLayout({required this.title, required this.subtitle, required this.child, this.actions = const []});
  final String title, subtitle; final Widget child; final List<Widget> actions;
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(28, 28, 28, 40),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(children: [
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(subtitle, style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Theme.of(context).hintColor)),
                ])),
                ...actions,
              ]),
              const SizedBox(height: 28),
              child,
            ],
          ),
        ),
      ),
    );
  }
}

class _Logo extends StatelessWidget { const _Logo({required this.compact}); final bool compact; @override Widget build(BuildContext context) => compact ? const Icon(Icons.auto_stories_rounded, color: AppTheme.gold, size: 30) : const Padding(padding: EdgeInsets.symmetric(horizontal: 14), child: Row(children: [Icon(Icons.auto_stories_rounded, color: AppTheme.gold), SizedBox(width: 8), Text('NOTAH GOLD', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.2))])); }
class _StatCard extends StatelessWidget {
  const _StatCard({required this.icon, required this.label, required this.value, required this.color});
  final IconData icon;
  final String label, value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 210,
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(children: [
            CircleAvatar(backgroundColor: color.withOpacity(.15), foregroundColor: color, child: Icon(icon)),
            const SizedBox(width: 12),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(value, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              Text(label, style: Theme.of(context).textTheme.bodySmall),
            ])),
          ]),
        ),
      ),
    );
  }
}
class _QuickAction extends StatelessWidget { const _QuickAction({required this.icon, required this.label, required this.onTap}); final IconData icon; final String label; final VoidCallback onTap; @override Widget build(BuildContext context) => OutlinedButton.icon(onPressed: onTap, icon: Icon(icon), label: Text(label), style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14), foregroundColor: AppTheme.gold, side: const BorderSide(color: AppTheme.gold))); }
class _NoteTile extends StatelessWidget { const _NoteTile({required this.note}); final NoteItem note; @override Widget build(BuildContext context) => Card(child: ListTile(leading: Icon(note.pinned ? Icons.push_pin : Icons.note_alt_outlined, color: AppTheme.gold), title: Text(note.title, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(note.preview), trailing: const Icon(Icons.chevron_left))); }

void _showNoteDialog(BuildContext context, void Function(String, String) onAdd) { final title = TextEditingController(); final body = TextEditingController(); showDialog(context: context, builder: (_) => AlertDialog(title: const Text('ملاحظة جديدة'), content: Column(mainAxisSize: MainAxisSize.min, children: [TextField(controller: title, autofocus: true, decoration: const InputDecoration(hintText: 'العنوان')), const SizedBox(height: 10), TextField(controller: body, maxLines: 3, decoration: const InputDecoration(hintText: 'اكتب فكرتك...'))]), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')), FilledButton(onPressed: () { if (title.text.trim().isNotEmpty) onAdd(title.text.trim(), body.text.trim()); Navigator.pop(context); }, child: const Text('حفظ'))])); }
void _showTaskDialog(BuildContext context, ValueChanged<String> onAdd) { final title = TextEditingController(); showDialog(context: context, builder: (_) => AlertDialog(title: const Text('مهمة جديدة'), content: TextField(controller: title, autofocus: true, decoration: const InputDecoration(hintText: 'ما الذي تريد إنجازه؟')), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')), FilledButton(onPressed: () { if (title.text.trim().isNotEmpty) onAdd(title.text.trim()); Navigator.pop(context); }, child: const Text('إضافة'))])); }
