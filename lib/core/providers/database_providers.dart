import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:drift/native.dart';

import '../database/app_database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase(NativeDatabase.memory());
  ref.onDispose(database.close);
  return database;
});
