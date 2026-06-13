import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'tables/games_table.dart';
import 'tables/trophies_table.dart';
import 'tables/progress_table.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [GamesTable, TrophiesTable, ProgressTable])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Progress queries
  Future<List<ProgressTableData>> getProgressByGame(String gameId) {
    return (select(progressTable)..where((p) => p.gameId.equals(gameId))).get();
  }

  Future<void> upsertProgress(ProgressTableCompanion entry) {
    return into(progressTable).insertOnConflictUpdate(entry);
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'r2p.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
