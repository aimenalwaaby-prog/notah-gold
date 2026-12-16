import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../shared/models/work_models.dart';

class WorkspaceState {
  const WorkspaceState({required this.notes, required this.tasks, this.themeMode = ThemeMode.dark});
  final List<NoteItem> notes;
  final List<TaskItem> tasks;
  final ThemeMode themeMode;

  WorkspaceState copyWith({List<NoteItem>? notes, List<TaskItem>? tasks, ThemeMode? themeMode}) => WorkspaceState(
        notes: notes ?? this.notes,
        tasks: tasks ?? this.tasks,
        themeMode: themeMode ?? this.themeMode,
      );
}

class WorkspaceController extends Notifier<WorkspaceState> {
  @override
  WorkspaceState build() => WorkspaceState(
        notes: [
          NoteItem(title: 'مرحبًا بك في نوتة جولد', preview: 'مساحة واحدة لأفكارك ومهامك ومشاريعك.', pinned: true),
          NoteItem(title: 'أفكار الأسبوع', preview: 'راجع الأهداف الصغيرة التي تريد إنجازها هذا الأسبوع.'),
        ],
        tasks: [
          TaskItem(title: 'استكشاف لوحة التحكم', priority: 'عالية'),
          TaskItem(title: 'إضافة أول ملاحظة شخصية'),
          TaskItem(title: 'تحديد أهداف الأسبوع'),
        ],
      );

  void addNote(String title, String preview) => state = state.copyWith(notes: [NoteItem(title: title, preview: preview), ...state.notes]);
  void addTask(String title) => state = state.copyWith(tasks: [TaskItem(title: title), ...state.tasks]);
  void toggleTask(TaskItem task) {
    task.done = !task.done;
    state = state.copyWith(tasks: [...state.tasks]);
  }
  void toggleTheme() => state = state.copyWith(themeMode: state.themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark);
}

final workspaceProvider = NotifierProvider<WorkspaceController, WorkspaceState>(WorkspaceController.new);
