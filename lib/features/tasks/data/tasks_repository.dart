import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';

class TasksRepository {
  TasksRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Stream<List<Task>> watchOpenTasks() {
    return (_database.select(_database.tasks)
          ..where((task) => task.isArchived.equals(false) & task.status.isNotIn(['completed', 'cancelled']))
          ..orderBy([(task) => OrderingTerm.asc(task.dueAt)]))
        .watch();
  }

  Future<Task> create({required String title, String description = '', String priority = 'medium'}) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _database.into(_database.tasks).insert(TasksCompanion.insert(
          id: id,
          title: title,
          description: Value(description),
          priority: Value(priority),
          createdAt: now,
          updatedAt: now,
        ));
    return (_database.select(_database.tasks)..where((task) => task.id.equals(id))).getSingle();
  }

  Future<void> setCompleted(String id, {required bool completed}) async {
    final now = DateTime.now().toUtc();
    await (_database.update(_database.tasks)..where((task) => task.id.equals(id))).write(TasksCompanion(
          status: Value(completed ? 'completed' : 'todo'),
          completedAt: Value(completed ? now : null),
          updatedAt: Value(now),
        ));
  }

  Future<void> archive(String id) async {
    await (_database.update(_database.tasks)..where((task) => task.id.equals(id))).write(TasksCompanion(
          isArchived: const Value(true),
          updatedAt: Value(DateTime.now().toUtc()),
        ));
  }
}
