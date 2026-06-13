import 'package:drift/drift.dart';

class ProgressTable extends Table {
  TextColumn get trophyId => text()();
  TextColumn get gameId => text()();
  BoolColumn get isCompleted => boolean().withDefault(const Constant(false))();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {trophyId};
}
