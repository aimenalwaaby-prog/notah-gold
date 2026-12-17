import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:notah_gold/core/database/app_database.dart';
import 'package:notah_gold/features/notes/data/notes_repository.dart';
import 'package:notah_gold/features/tasks/data/tasks_repository.dart';

void main() {
  late AppDatabase database;
  late NotesRepository notes;
  late TasksRepository tasks;

  setUp(() {
    database = AppDatabase(NativeDatabase.memory());
    notes = NotesRepository(database);
    tasks = TasksRepository(database);
  });

  tearDown(() => database.close());

  test('creates and archives a note', () async {
    final note = await notes.create(title: 'ملاحظة اختبار', content: 'محتوى');
    expect((await database.activeNotes()).single.title, 'ملاحظة اختبار');
    await notes.archive(note.id);
    expect(await database.activeNotes(), isEmpty);
  });

  test('creates and completes a task', () async {
    final task = await tasks.create(title: 'مهمة اختبار');
    expect((await database.openTasks()).single.id, task.id);
    await tasks.setCompleted(task.id, completed: true);
    expect(await database.openTasks(), isEmpty);
  });
}
