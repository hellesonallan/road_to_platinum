import 'package:drift/drift.dart';

class TrophiesTable extends Table {
  TextColumn get id => text()();
  TextColumn get gameId => text()();
  TextColumn get name => text()();
  TextColumn get description => text()();
  TextColumn get type => text()();
  BoolColumn get isMissable => boolean()();
  BoolColumn get isHidden => boolean()();
  TextColumn get hint => text().nullable()();
  IntColumn get orderIndex => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
