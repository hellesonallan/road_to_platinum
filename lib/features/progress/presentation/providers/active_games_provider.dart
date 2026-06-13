import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../database/database_provider.dart';

class ActiveGame {
  final String id;
  final String name;
  final String platform;
  final int completedTrophies;
  final int totalTrophies;

  const ActiveGame({
    required this.id,
    required this.name,
    required this.platform,
    required this.completedTrophies,
    required this.totalTrophies,
  });
}

final activeGamesProvider = StreamProvider<List<ActiveGame>>((ref) {
  final db = ref.watch(databaseProvider);
  return db.watchActiveGames().map((rows) => rows
      .map((r) => ActiveGame(
            id: r['id'] as String,
            name: r['name'] as String,
            platform: r['platform'] as String,
            completedTrophies: r['completed'] as int,
            totalTrophies: r['total'] as int,
          ))
      .toList());
});
