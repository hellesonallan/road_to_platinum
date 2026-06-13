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

  Future<List<ProgressTableData>> getProgressByGame(String gameId) {
    return (select(progressTable)..where((p) => p.gameId.equals(gameId))).get();
  }

  Future<void> upsertProgress(ProgressTableCompanion entry) {
    return into(progressTable).insertOnConflictUpdate(entry);
  }

  // ← adicionar a partir daqui

  Stream<List<Map<String, dynamic>>> watchActiveGamesRaw() {
    final query = (selectOnly(progressTable)
      ..addColumns([
        progressTable.gameId,
        progressTable.isCompleted.count(),
      ])
      ..where(progressTable.isCompleted.equals(true))
      ..groupBy([progressTable.gameId]));

    return query.watch().map((rows) => rows
        .map((r) => {
              'game_id': r.read(progressTable.gameId),
              'completed': r.read(progressTable.isCompleted.count()),
            })
        .toList());
  }

  Stream<List<Map<String, dynamic>>> watchActiveGames() {
    return watchActiveGamesRaw().map((rows) {
      return rows
          .map((row) {
            final gameId = row['game_id'] as String;
            final completed = row['completed'] as int;
            final gameData = _allGames.firstWhere(
              (g) => g['id'] == gameId,
              orElse: () => {},
            );
            if (gameData.isEmpty) return null;
            return {
              'id': gameId,
              'name': gameData['name'],
              'platform': gameData['platform'],
              'completed': completed,
              'total': gameData['total'],
            };
          })
          .whereType<Map<String, dynamic>>()
          .toList();
    });
  }

  static const _allGames = [
    {
      'id': 'gow-ragnarok',
      'name': 'God of War Ragnarök',
      'platform': 'PS5',
      'total': 6
    },
    {
      'id': 'tlou-1',
      'name': 'The Last of Us Part I',
      'platform': 'PS5',
      'total': 39
    },
    {
      'id': 'spider-man-2',
      'name': 'Marvel\'s Spider-Man 2',
      'platform': 'PS5',
      'total': 42
    },
    {'id': 'bloodborne', 'name': 'Bloodborne', 'platform': 'PS4', 'total': 36},
    {
      'id': 'horizon-fw',
      'name': 'Horizon Forbidden West',
      'platform': 'PS5',
      'total': 59
    },
  ];

  // ← até aqui
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'r2p.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
