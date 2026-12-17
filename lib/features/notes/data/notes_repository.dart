import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../../core/database/app_database.dart';

class NotesRepository {
  NotesRepository(this._database, {Uuid? uuid}) : _uuid = uuid ?? const Uuid();

  final AppDatabase _database;
  final Uuid _uuid;

  Stream<List<Note>> watchActiveNotes() {
    return (_database.select(_database.notes)
          ..where((note) => note.deletedAt.isNull() & note.isArchived.equals(false))
          ..orderBy([(note) => OrderingTerm.desc(note.updatedAt)]))
        .watch();
  }

  Future<Note> create({required String title, String content = '', String format = 'plain', bool pinned = false}) async {
    final now = DateTime.now().toUtc();
    final id = _uuid.v4();
    await _database.into(_database.notes).insert(NotesCompanion.insert(
          id: id,
          title: title,
          content: Value(content),
          format: Value(format),
          isPinned: Value(pinned),
          createdAt: now,
          updatedAt: now,
        ));
    return (_database.select(_database.notes)..where((note) => note.id.equals(id))).getSingle();
  }

  Future<void> updateContent({required String id, required String title, required String content}) async {
    await (_database.update(_database.notes)..where((note) => note.id.equals(id))).write(NotesCompanion(
          title: Value(title),
          content: Value(content),
          updatedAt: Value(DateTime.now().toUtc()),
        ));
  }

  Future<void> archive(String id) async {
    await (_database.update(_database.notes)..where((note) => note.id.equals(id))).write(NotesCompanion(
          isArchived: const Value(true),
          updatedAt: Value(DateTime.now().toUtc()),
        ));
  }
}
