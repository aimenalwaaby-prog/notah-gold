import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/notes/data/notes_repository.dart';
import '../../features/tasks/data/tasks_repository.dart';
import 'database_providers.dart';

final notesRepositoryProvider = Provider<NotesRepository>((ref) {
  return NotesRepository(ref.watch(databaseProvider));
});

final tasksRepositoryProvider = Provider<TasksRepository>((ref) {
  return TasksRepository(ref.watch(databaseProvider));
});
