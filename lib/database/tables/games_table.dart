import 'package:drift/drift.dart';

class GamesTable extends Table {
  TextColumn get id => text()();
  TextColumn get name => text()();
  TextColumn get slug => text()();
  TextColumn get platform => text()();
  TextColumn get coverUrl => text().nullable()();
  IntColumn get difficulty => integer()();
  IntColumn get estimatedHours => integer()();
  IntColumn get totalTrophies => integer()();
  BoolColumn get hasMissables => boolean()();

  @override
  Set<Column> get primaryKey => {id};
}
