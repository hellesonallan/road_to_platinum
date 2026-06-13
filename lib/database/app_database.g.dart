// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $GamesTableTable extends GamesTable
    with TableInfo<$GamesTableTable, GamesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $GamesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _slugMeta = const VerificationMeta('slug');
  @override
  late final GeneratedColumn<String> slug = GeneratedColumn<String>(
      'slug', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _platformMeta =
      const VerificationMeta('platform');
  @override
  late final GeneratedColumn<String> platform = GeneratedColumn<String>(
      'platform', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _coverUrlMeta =
      const VerificationMeta('coverUrl');
  @override
  late final GeneratedColumn<String> coverUrl = GeneratedColumn<String>(
      'cover_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _difficultyMeta =
      const VerificationMeta('difficulty');
  @override
  late final GeneratedColumn<int> difficulty = GeneratedColumn<int>(
      'difficulty', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _estimatedHoursMeta =
      const VerificationMeta('estimatedHours');
  @override
  late final GeneratedColumn<int> estimatedHours = GeneratedColumn<int>(
      'estimated_hours', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalTrophiesMeta =
      const VerificationMeta('totalTrophies');
  @override
  late final GeneratedColumn<int> totalTrophies = GeneratedColumn<int>(
      'total_trophies', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _hasMissablesMeta =
      const VerificationMeta('hasMissables');
  @override
  late final GeneratedColumn<bool> hasMissables = GeneratedColumn<bool>(
      'has_missables', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("has_missables" IN (0, 1))'));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        name,
        slug,
        platform,
        coverUrl,
        difficulty,
        estimatedHours,
        totalTrophies,
        hasMissables
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'games_table';
  @override
  VerificationContext validateIntegrity(Insertable<GamesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('slug')) {
      context.handle(
          _slugMeta, slug.isAcceptableOrUnknown(data['slug']!, _slugMeta));
    } else if (isInserting) {
      context.missing(_slugMeta);
    }
    if (data.containsKey('platform')) {
      context.handle(_platformMeta,
          platform.isAcceptableOrUnknown(data['platform']!, _platformMeta));
    } else if (isInserting) {
      context.missing(_platformMeta);
    }
    if (data.containsKey('cover_url')) {
      context.handle(_coverUrlMeta,
          coverUrl.isAcceptableOrUnknown(data['cover_url']!, _coverUrlMeta));
    }
    if (data.containsKey('difficulty')) {
      context.handle(
          _difficultyMeta,
          difficulty.isAcceptableOrUnknown(
              data['difficulty']!, _difficultyMeta));
    } else if (isInserting) {
      context.missing(_difficultyMeta);
    }
    if (data.containsKey('estimated_hours')) {
      context.handle(
          _estimatedHoursMeta,
          estimatedHours.isAcceptableOrUnknown(
              data['estimated_hours']!, _estimatedHoursMeta));
    } else if (isInserting) {
      context.missing(_estimatedHoursMeta);
    }
    if (data.containsKey('total_trophies')) {
      context.handle(
          _totalTrophiesMeta,
          totalTrophies.isAcceptableOrUnknown(
              data['total_trophies']!, _totalTrophiesMeta));
    } else if (isInserting) {
      context.missing(_totalTrophiesMeta);
    }
    if (data.containsKey('has_missables')) {
      context.handle(
          _hasMissablesMeta,
          hasMissables.isAcceptableOrUnknown(
              data['has_missables']!, _hasMissablesMeta));
    } else if (isInserting) {
      context.missing(_hasMissablesMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  GamesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return GamesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      slug: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}slug'])!,
      platform: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}platform'])!,
      coverUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}cover_url']),
      difficulty: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}difficulty'])!,
      estimatedHours: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}estimated_hours'])!,
      totalTrophies: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_trophies'])!,
      hasMissables: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}has_missables'])!,
    );
  }

  @override
  $GamesTableTable createAlias(String alias) {
    return $GamesTableTable(attachedDatabase, alias);
  }
}

class GamesTableData extends DataClass implements Insertable<GamesTableData> {
  final String id;
  final String name;
  final String slug;
  final String platform;
  final String? coverUrl;
  final int difficulty;
  final int estimatedHours;
  final int totalTrophies;
  final bool hasMissables;
  const GamesTableData(
      {required this.id,
      required this.name,
      required this.slug,
      required this.platform,
      this.coverUrl,
      required this.difficulty,
      required this.estimatedHours,
      required this.totalTrophies,
      required this.hasMissables});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['slug'] = Variable<String>(slug);
    map['platform'] = Variable<String>(platform);
    if (!nullToAbsent || coverUrl != null) {
      map['cover_url'] = Variable<String>(coverUrl);
    }
    map['difficulty'] = Variable<int>(difficulty);
    map['estimated_hours'] = Variable<int>(estimatedHours);
    map['total_trophies'] = Variable<int>(totalTrophies);
    map['has_missables'] = Variable<bool>(hasMissables);
    return map;
  }

  GamesTableCompanion toCompanion(bool nullToAbsent) {
    return GamesTableCompanion(
      id: Value(id),
      name: Value(name),
      slug: Value(slug),
      platform: Value(platform),
      coverUrl: coverUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(coverUrl),
      difficulty: Value(difficulty),
      estimatedHours: Value(estimatedHours),
      totalTrophies: Value(totalTrophies),
      hasMissables: Value(hasMissables),
    );
  }

  factory GamesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return GamesTableData(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      slug: serializer.fromJson<String>(json['slug']),
      platform: serializer.fromJson<String>(json['platform']),
      coverUrl: serializer.fromJson<String?>(json['coverUrl']),
      difficulty: serializer.fromJson<int>(json['difficulty']),
      estimatedHours: serializer.fromJson<int>(json['estimatedHours']),
      totalTrophies: serializer.fromJson<int>(json['totalTrophies']),
      hasMissables: serializer.fromJson<bool>(json['hasMissables']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'slug': serializer.toJson<String>(slug),
      'platform': serializer.toJson<String>(platform),
      'coverUrl': serializer.toJson<String?>(coverUrl),
      'difficulty': serializer.toJson<int>(difficulty),
      'estimatedHours': serializer.toJson<int>(estimatedHours),
      'totalTrophies': serializer.toJson<int>(totalTrophies),
      'hasMissables': serializer.toJson<bool>(hasMissables),
    };
  }

  GamesTableData copyWith(
          {String? id,
          String? name,
          String? slug,
          String? platform,
          Value<String?> coverUrl = const Value.absent(),
          int? difficulty,
          int? estimatedHours,
          int? totalTrophies,
          bool? hasMissables}) =>
      GamesTableData(
        id: id ?? this.id,
        name: name ?? this.name,
        slug: slug ?? this.slug,
        platform: platform ?? this.platform,
        coverUrl: coverUrl.present ? coverUrl.value : this.coverUrl,
        difficulty: difficulty ?? this.difficulty,
        estimatedHours: estimatedHours ?? this.estimatedHours,
        totalTrophies: totalTrophies ?? this.totalTrophies,
        hasMissables: hasMissables ?? this.hasMissables,
      );
  GamesTableData copyWithCompanion(GamesTableCompanion data) {
    return GamesTableData(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      slug: data.slug.present ? data.slug.value : this.slug,
      platform: data.platform.present ? data.platform.value : this.platform,
      coverUrl: data.coverUrl.present ? data.coverUrl.value : this.coverUrl,
      difficulty:
          data.difficulty.present ? data.difficulty.value : this.difficulty,
      estimatedHours: data.estimatedHours.present
          ? data.estimatedHours.value
          : this.estimatedHours,
      totalTrophies: data.totalTrophies.present
          ? data.totalTrophies.value
          : this.totalTrophies,
      hasMissables: data.hasMissables.present
          ? data.hasMissables.value
          : this.hasMissables,
    );
  }

  @override
  String toString() {
    return (StringBuffer('GamesTableData(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('slug: $slug, ')
          ..write('platform: $platform, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('difficulty: $difficulty, ')
          ..write('estimatedHours: $estimatedHours, ')
          ..write('totalTrophies: $totalTrophies, ')
          ..write('hasMissables: $hasMissables')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, name, slug, platform, coverUrl,
      difficulty, estimatedHours, totalTrophies, hasMissables);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is GamesTableData &&
          other.id == this.id &&
          other.name == this.name &&
          other.slug == this.slug &&
          other.platform == this.platform &&
          other.coverUrl == this.coverUrl &&
          other.difficulty == this.difficulty &&
          other.estimatedHours == this.estimatedHours &&
          other.totalTrophies == this.totalTrophies &&
          other.hasMissables == this.hasMissables);
}

class GamesTableCompanion extends UpdateCompanion<GamesTableData> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> slug;
  final Value<String> platform;
  final Value<String?> coverUrl;
  final Value<int> difficulty;
  final Value<int> estimatedHours;
  final Value<int> totalTrophies;
  final Value<bool> hasMissables;
  final Value<int> rowid;
  const GamesTableCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.slug = const Value.absent(),
    this.platform = const Value.absent(),
    this.coverUrl = const Value.absent(),
    this.difficulty = const Value.absent(),
    this.estimatedHours = const Value.absent(),
    this.totalTrophies = const Value.absent(),
    this.hasMissables = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  GamesTableCompanion.insert({
    required String id,
    required String name,
    required String slug,
    required String platform,
    this.coverUrl = const Value.absent(),
    required int difficulty,
    required int estimatedHours,
    required int totalTrophies,
    required bool hasMissables,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        name = Value(name),
        slug = Value(slug),
        platform = Value(platform),
        difficulty = Value(difficulty),
        estimatedHours = Value(estimatedHours),
        totalTrophies = Value(totalTrophies),
        hasMissables = Value(hasMissables);
  static Insertable<GamesTableData> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? slug,
    Expression<String>? platform,
    Expression<String>? coverUrl,
    Expression<int>? difficulty,
    Expression<int>? estimatedHours,
    Expression<int>? totalTrophies,
    Expression<bool>? hasMissables,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (slug != null) 'slug': slug,
      if (platform != null) 'platform': platform,
      if (coverUrl != null) 'cover_url': coverUrl,
      if (difficulty != null) 'difficulty': difficulty,
      if (estimatedHours != null) 'estimated_hours': estimatedHours,
      if (totalTrophies != null) 'total_trophies': totalTrophies,
      if (hasMissables != null) 'has_missables': hasMissables,
      if (rowid != null) 'rowid': rowid,
    });
  }

  GamesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? name,
      Value<String>? slug,
      Value<String>? platform,
      Value<String?>? coverUrl,
      Value<int>? difficulty,
      Value<int>? estimatedHours,
      Value<int>? totalTrophies,
      Value<bool>? hasMissables,
      Value<int>? rowid}) {
    return GamesTableCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      slug: slug ?? this.slug,
      platform: platform ?? this.platform,
      coverUrl: coverUrl ?? this.coverUrl,
      difficulty: difficulty ?? this.difficulty,
      estimatedHours: estimatedHours ?? this.estimatedHours,
      totalTrophies: totalTrophies ?? this.totalTrophies,
      hasMissables: hasMissables ?? this.hasMissables,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (slug.present) {
      map['slug'] = Variable<String>(slug.value);
    }
    if (platform.present) {
      map['platform'] = Variable<String>(platform.value);
    }
    if (coverUrl.present) {
      map['cover_url'] = Variable<String>(coverUrl.value);
    }
    if (difficulty.present) {
      map['difficulty'] = Variable<int>(difficulty.value);
    }
    if (estimatedHours.present) {
      map['estimated_hours'] = Variable<int>(estimatedHours.value);
    }
    if (totalTrophies.present) {
      map['total_trophies'] = Variable<int>(totalTrophies.value);
    }
    if (hasMissables.present) {
      map['has_missables'] = Variable<bool>(hasMissables.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('GamesTableCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('slug: $slug, ')
          ..write('platform: $platform, ')
          ..write('coverUrl: $coverUrl, ')
          ..write('difficulty: $difficulty, ')
          ..write('estimatedHours: $estimatedHours, ')
          ..write('totalTrophies: $totalTrophies, ')
          ..write('hasMissables: $hasMissables, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrophiesTableTable extends TrophiesTable
    with TableInfo<$TrophiesTableTable, TrophiesTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrophiesTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
      'game_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
      'name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _descriptionMeta =
      const VerificationMeta('description');
  @override
  late final GeneratedColumn<String> description = GeneratedColumn<String>(
      'description', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _typeMeta = const VerificationMeta('type');
  @override
  late final GeneratedColumn<String> type = GeneratedColumn<String>(
      'type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isMissableMeta =
      const VerificationMeta('isMissable');
  @override
  late final GeneratedColumn<bool> isMissable = GeneratedColumn<bool>(
      'is_missable', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_missable" IN (0, 1))'));
  static const VerificationMeta _isHiddenMeta =
      const VerificationMeta('isHidden');
  @override
  late final GeneratedColumn<bool> isHidden = GeneratedColumn<bool>(
      'is_hidden', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_hidden" IN (0, 1))'));
  static const VerificationMeta _hintMeta = const VerificationMeta('hint');
  @override
  late final GeneratedColumn<String> hint = GeneratedColumn<String>(
      'hint', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _orderIndexMeta =
      const VerificationMeta('orderIndex');
  @override
  late final GeneratedColumn<int> orderIndex = GeneratedColumn<int>(
      'order_index', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        gameId,
        name,
        description,
        type,
        isMissable,
        isHidden,
        hint,
        orderIndex
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trophies_table';
  @override
  VerificationContext validateIntegrity(Insertable<TrophiesTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(_gameIdMeta,
          gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta));
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
          _nameMeta, name.isAcceptableOrUnknown(data['name']!, _nameMeta));
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('description')) {
      context.handle(
          _descriptionMeta,
          description.isAcceptableOrUnknown(
              data['description']!, _descriptionMeta));
    } else if (isInserting) {
      context.missing(_descriptionMeta);
    }
    if (data.containsKey('type')) {
      context.handle(
          _typeMeta, type.isAcceptableOrUnknown(data['type']!, _typeMeta));
    } else if (isInserting) {
      context.missing(_typeMeta);
    }
    if (data.containsKey('is_missable')) {
      context.handle(
          _isMissableMeta,
          isMissable.isAcceptableOrUnknown(
              data['is_missable']!, _isMissableMeta));
    } else if (isInserting) {
      context.missing(_isMissableMeta);
    }
    if (data.containsKey('is_hidden')) {
      context.handle(_isHiddenMeta,
          isHidden.isAcceptableOrUnknown(data['is_hidden']!, _isHiddenMeta));
    } else if (isInserting) {
      context.missing(_isHiddenMeta);
    }
    if (data.containsKey('hint')) {
      context.handle(
          _hintMeta, hint.isAcceptableOrUnknown(data['hint']!, _hintMeta));
    }
    if (data.containsKey('order_index')) {
      context.handle(
          _orderIndexMeta,
          orderIndex.isAcceptableOrUnknown(
              data['order_index']!, _orderIndexMeta));
    } else if (isInserting) {
      context.missing(_orderIndexMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  TrophiesTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrophiesTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      gameId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}game_id'])!,
      name: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}name'])!,
      description: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}description'])!,
      type: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}type'])!,
      isMissable: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_missable'])!,
      isHidden: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_hidden'])!,
      hint: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}hint']),
      orderIndex: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}order_index'])!,
    );
  }

  @override
  $TrophiesTableTable createAlias(String alias) {
    return $TrophiesTableTable(attachedDatabase, alias);
  }
}

class TrophiesTableData extends DataClass
    implements Insertable<TrophiesTableData> {
  final String id;
  final String gameId;
  final String name;
  final String description;
  final String type;
  final bool isMissable;
  final bool isHidden;
  final String? hint;
  final int orderIndex;
  const TrophiesTableData(
      {required this.id,
      required this.gameId,
      required this.name,
      required this.description,
      required this.type,
      required this.isMissable,
      required this.isHidden,
      this.hint,
      required this.orderIndex});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['game_id'] = Variable<String>(gameId);
    map['name'] = Variable<String>(name);
    map['description'] = Variable<String>(description);
    map['type'] = Variable<String>(type);
    map['is_missable'] = Variable<bool>(isMissable);
    map['is_hidden'] = Variable<bool>(isHidden);
    if (!nullToAbsent || hint != null) {
      map['hint'] = Variable<String>(hint);
    }
    map['order_index'] = Variable<int>(orderIndex);
    return map;
  }

  TrophiesTableCompanion toCompanion(bool nullToAbsent) {
    return TrophiesTableCompanion(
      id: Value(id),
      gameId: Value(gameId),
      name: Value(name),
      description: Value(description),
      type: Value(type),
      isMissable: Value(isMissable),
      isHidden: Value(isHidden),
      hint: hint == null && nullToAbsent ? const Value.absent() : Value(hint),
      orderIndex: Value(orderIndex),
    );
  }

  factory TrophiesTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrophiesTableData(
      id: serializer.fromJson<String>(json['id']),
      gameId: serializer.fromJson<String>(json['gameId']),
      name: serializer.fromJson<String>(json['name']),
      description: serializer.fromJson<String>(json['description']),
      type: serializer.fromJson<String>(json['type']),
      isMissable: serializer.fromJson<bool>(json['isMissable']),
      isHidden: serializer.fromJson<bool>(json['isHidden']),
      hint: serializer.fromJson<String?>(json['hint']),
      orderIndex: serializer.fromJson<int>(json['orderIndex']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'gameId': serializer.toJson<String>(gameId),
      'name': serializer.toJson<String>(name),
      'description': serializer.toJson<String>(description),
      'type': serializer.toJson<String>(type),
      'isMissable': serializer.toJson<bool>(isMissable),
      'isHidden': serializer.toJson<bool>(isHidden),
      'hint': serializer.toJson<String?>(hint),
      'orderIndex': serializer.toJson<int>(orderIndex),
    };
  }

  TrophiesTableData copyWith(
          {String? id,
          String? gameId,
          String? name,
          String? description,
          String? type,
          bool? isMissable,
          bool? isHidden,
          Value<String?> hint = const Value.absent(),
          int? orderIndex}) =>
      TrophiesTableData(
        id: id ?? this.id,
        gameId: gameId ?? this.gameId,
        name: name ?? this.name,
        description: description ?? this.description,
        type: type ?? this.type,
        isMissable: isMissable ?? this.isMissable,
        isHidden: isHidden ?? this.isHidden,
        hint: hint.present ? hint.value : this.hint,
        orderIndex: orderIndex ?? this.orderIndex,
      );
  TrophiesTableData copyWithCompanion(TrophiesTableCompanion data) {
    return TrophiesTableData(
      id: data.id.present ? data.id.value : this.id,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      name: data.name.present ? data.name.value : this.name,
      description:
          data.description.present ? data.description.value : this.description,
      type: data.type.present ? data.type.value : this.type,
      isMissable:
          data.isMissable.present ? data.isMissable.value : this.isMissable,
      isHidden: data.isHidden.present ? data.isHidden.value : this.isHidden,
      hint: data.hint.present ? data.hint.value : this.hint,
      orderIndex:
          data.orderIndex.present ? data.orderIndex.value : this.orderIndex,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrophiesTableData(')
          ..write('id: $id, ')
          ..write('gameId: $gameId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('isMissable: $isMissable, ')
          ..write('isHidden: $isHidden, ')
          ..write('hint: $hint, ')
          ..write('orderIndex: $orderIndex')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, gameId, name, description, type,
      isMissable, isHidden, hint, orderIndex);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrophiesTableData &&
          other.id == this.id &&
          other.gameId == this.gameId &&
          other.name == this.name &&
          other.description == this.description &&
          other.type == this.type &&
          other.isMissable == this.isMissable &&
          other.isHidden == this.isHidden &&
          other.hint == this.hint &&
          other.orderIndex == this.orderIndex);
}

class TrophiesTableCompanion extends UpdateCompanion<TrophiesTableData> {
  final Value<String> id;
  final Value<String> gameId;
  final Value<String> name;
  final Value<String> description;
  final Value<String> type;
  final Value<bool> isMissable;
  final Value<bool> isHidden;
  final Value<String?> hint;
  final Value<int> orderIndex;
  final Value<int> rowid;
  const TrophiesTableCompanion({
    this.id = const Value.absent(),
    this.gameId = const Value.absent(),
    this.name = const Value.absent(),
    this.description = const Value.absent(),
    this.type = const Value.absent(),
    this.isMissable = const Value.absent(),
    this.isHidden = const Value.absent(),
    this.hint = const Value.absent(),
    this.orderIndex = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrophiesTableCompanion.insert({
    required String id,
    required String gameId,
    required String name,
    required String description,
    required String type,
    required bool isMissable,
    required bool isHidden,
    this.hint = const Value.absent(),
    required int orderIndex,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        gameId = Value(gameId),
        name = Value(name),
        description = Value(description),
        type = Value(type),
        isMissable = Value(isMissable),
        isHidden = Value(isHidden),
        orderIndex = Value(orderIndex);
  static Insertable<TrophiesTableData> custom({
    Expression<String>? id,
    Expression<String>? gameId,
    Expression<String>? name,
    Expression<String>? description,
    Expression<String>? type,
    Expression<bool>? isMissable,
    Expression<bool>? isHidden,
    Expression<String>? hint,
    Expression<int>? orderIndex,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (gameId != null) 'game_id': gameId,
      if (name != null) 'name': name,
      if (description != null) 'description': description,
      if (type != null) 'type': type,
      if (isMissable != null) 'is_missable': isMissable,
      if (isHidden != null) 'is_hidden': isHidden,
      if (hint != null) 'hint': hint,
      if (orderIndex != null) 'order_index': orderIndex,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrophiesTableCompanion copyWith(
      {Value<String>? id,
      Value<String>? gameId,
      Value<String>? name,
      Value<String>? description,
      Value<String>? type,
      Value<bool>? isMissable,
      Value<bool>? isHidden,
      Value<String?>? hint,
      Value<int>? orderIndex,
      Value<int>? rowid}) {
    return TrophiesTableCompanion(
      id: id ?? this.id,
      gameId: gameId ?? this.gameId,
      name: name ?? this.name,
      description: description ?? this.description,
      type: type ?? this.type,
      isMissable: isMissable ?? this.isMissable,
      isHidden: isHidden ?? this.isHidden,
      hint: hint ?? this.hint,
      orderIndex: orderIndex ?? this.orderIndex,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (description.present) {
      map['description'] = Variable<String>(description.value);
    }
    if (type.present) {
      map['type'] = Variable<String>(type.value);
    }
    if (isMissable.present) {
      map['is_missable'] = Variable<bool>(isMissable.value);
    }
    if (isHidden.present) {
      map['is_hidden'] = Variable<bool>(isHidden.value);
    }
    if (hint.present) {
      map['hint'] = Variable<String>(hint.value);
    }
    if (orderIndex.present) {
      map['order_index'] = Variable<int>(orderIndex.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrophiesTableCompanion(')
          ..write('id: $id, ')
          ..write('gameId: $gameId, ')
          ..write('name: $name, ')
          ..write('description: $description, ')
          ..write('type: $type, ')
          ..write('isMissable: $isMissable, ')
          ..write('isHidden: $isHidden, ')
          ..write('hint: $hint, ')
          ..write('orderIndex: $orderIndex, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressTableTable extends ProgressTable
    with TableInfo<$ProgressTableTable, ProgressTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _trophyIdMeta =
      const VerificationMeta('trophyId');
  @override
  late final GeneratedColumn<String> trophyId = GeneratedColumn<String>(
      'trophy_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _gameIdMeta = const VerificationMeta('gameId');
  @override
  late final GeneratedColumn<String> gameId = GeneratedColumn<String>(
      'game_id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'),
      defaultValue: const Constant(false));
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [trophyId, gameId, isCompleted, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_table';
  @override
  VerificationContext validateIntegrity(Insertable<ProgressTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('trophy_id')) {
      context.handle(_trophyIdMeta,
          trophyId.isAcceptableOrUnknown(data['trophy_id']!, _trophyIdMeta));
    } else if (isInserting) {
      context.missing(_trophyIdMeta);
    }
    if (data.containsKey('game_id')) {
      context.handle(_gameIdMeta,
          gameId.isAcceptableOrUnknown(data['game_id']!, _gameIdMeta));
    } else if (isInserting) {
      context.missing(_gameIdMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {trophyId};
  @override
  ProgressTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressTableData(
      trophyId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}trophy_id'])!,
      gameId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}game_id'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $ProgressTableTable createAlias(String alias) {
    return $ProgressTableTable(attachedDatabase, alias);
  }
}

class ProgressTableData extends DataClass
    implements Insertable<ProgressTableData> {
  final String trophyId;
  final String gameId;
  final bool isCompleted;
  final DateTime updatedAt;
  const ProgressTableData(
      {required this.trophyId,
      required this.gameId,
      required this.isCompleted,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['trophy_id'] = Variable<String>(trophyId);
    map['game_id'] = Variable<String>(gameId);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProgressTableCompanion toCompanion(bool nullToAbsent) {
    return ProgressTableCompanion(
      trophyId: Value(trophyId),
      gameId: Value(gameId),
      isCompleted: Value(isCompleted),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProgressTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressTableData(
      trophyId: serializer.fromJson<String>(json['trophyId']),
      gameId: serializer.fromJson<String>(json['gameId']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trophyId': serializer.toJson<String>(trophyId),
      'gameId': serializer.toJson<String>(gameId),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProgressTableData copyWith(
          {String? trophyId,
          String? gameId,
          bool? isCompleted,
          DateTime? updatedAt}) =>
      ProgressTableData(
        trophyId: trophyId ?? this.trophyId,
        gameId: gameId ?? this.gameId,
        isCompleted: isCompleted ?? this.isCompleted,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  ProgressTableData copyWithCompanion(ProgressTableCompanion data) {
    return ProgressTableData(
      trophyId: data.trophyId.present ? data.trophyId.value : this.trophyId,
      gameId: data.gameId.present ? data.gameId.value : this.gameId,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressTableData(')
          ..write('trophyId: $trophyId, ')
          ..write('gameId: $gameId, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(trophyId, gameId, isCompleted, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressTableData &&
          other.trophyId == this.trophyId &&
          other.gameId == this.gameId &&
          other.isCompleted == this.isCompleted &&
          other.updatedAt == this.updatedAt);
}

class ProgressTableCompanion extends UpdateCompanion<ProgressTableData> {
  final Value<String> trophyId;
  final Value<String> gameId;
  final Value<bool> isCompleted;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProgressTableCompanion({
    this.trophyId = const Value.absent(),
    this.gameId = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressTableCompanion.insert({
    required String trophyId,
    required String gameId,
    this.isCompleted = const Value.absent(),
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : trophyId = Value(trophyId),
        gameId = Value(gameId),
        updatedAt = Value(updatedAt);
  static Insertable<ProgressTableData> custom({
    Expression<String>? trophyId,
    Expression<String>? gameId,
    Expression<bool>? isCompleted,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (trophyId != null) 'trophy_id': trophyId,
      if (gameId != null) 'game_id': gameId,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressTableCompanion copyWith(
      {Value<String>? trophyId,
      Value<String>? gameId,
      Value<bool>? isCompleted,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return ProgressTableCompanion(
      trophyId: trophyId ?? this.trophyId,
      gameId: gameId ?? this.gameId,
      isCompleted: isCompleted ?? this.isCompleted,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (trophyId.present) {
      map['trophy_id'] = Variable<String>(trophyId.value);
    }
    if (gameId.present) {
      map['game_id'] = Variable<String>(gameId.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ProgressTableCompanion(')
          ..write('trophyId: $trophyId, ')
          ..write('gameId: $gameId, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $GamesTableTable gamesTable = $GamesTableTable(this);
  late final $TrophiesTableTable trophiesTable = $TrophiesTableTable(this);
  late final $ProgressTableTable progressTable = $ProgressTableTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [gamesTable, trophiesTable, progressTable];
}

typedef $$GamesTableTableCreateCompanionBuilder = GamesTableCompanion Function({
  required String id,
  required String name,
  required String slug,
  required String platform,
  Value<String?> coverUrl,
  required int difficulty,
  required int estimatedHours,
  required int totalTrophies,
  required bool hasMissables,
  Value<int> rowid,
});
typedef $$GamesTableTableUpdateCompanionBuilder = GamesTableCompanion Function({
  Value<String> id,
  Value<String> name,
  Value<String> slug,
  Value<String> platform,
  Value<String?> coverUrl,
  Value<int> difficulty,
  Value<int> estimatedHours,
  Value<int> totalTrophies,
  Value<bool> hasMissables,
  Value<int> rowid,
});

class $$GamesTableTableFilterComposer
    extends Composer<_$AppDatabase, $GamesTableTable> {
  $$GamesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get coverUrl => $composableBuilder(
      column: $table.coverUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get estimatedHours => $composableBuilder(
      column: $table.estimatedHours,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalTrophies => $composableBuilder(
      column: $table.totalTrophies, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get hasMissables => $composableBuilder(
      column: $table.hasMissables, builder: (column) => ColumnFilters(column));
}

class $$GamesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $GamesTableTable> {
  $$GamesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get slug => $composableBuilder(
      column: $table.slug, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get platform => $composableBuilder(
      column: $table.platform, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get coverUrl => $composableBuilder(
      column: $table.coverUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get estimatedHours => $composableBuilder(
      column: $table.estimatedHours,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalTrophies => $composableBuilder(
      column: $table.totalTrophies,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get hasMissables => $composableBuilder(
      column: $table.hasMissables,
      builder: (column) => ColumnOrderings(column));
}

class $$GamesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $GamesTableTable> {
  $$GamesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get slug =>
      $composableBuilder(column: $table.slug, builder: (column) => column);

  GeneratedColumn<String> get platform =>
      $composableBuilder(column: $table.platform, builder: (column) => column);

  GeneratedColumn<String> get coverUrl =>
      $composableBuilder(column: $table.coverUrl, builder: (column) => column);

  GeneratedColumn<int> get difficulty => $composableBuilder(
      column: $table.difficulty, builder: (column) => column);

  GeneratedColumn<int> get estimatedHours => $composableBuilder(
      column: $table.estimatedHours, builder: (column) => column);

  GeneratedColumn<int> get totalTrophies => $composableBuilder(
      column: $table.totalTrophies, builder: (column) => column);

  GeneratedColumn<bool> get hasMissables => $composableBuilder(
      column: $table.hasMissables, builder: (column) => column);
}

class $$GamesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $GamesTableTable,
    GamesTableData,
    $$GamesTableTableFilterComposer,
    $$GamesTableTableOrderingComposer,
    $$GamesTableTableAnnotationComposer,
    $$GamesTableTableCreateCompanionBuilder,
    $$GamesTableTableUpdateCompanionBuilder,
    (
      GamesTableData,
      BaseReferences<_$AppDatabase, $GamesTableTable, GamesTableData>
    ),
    GamesTableData,
    PrefetchHooks Function()> {
  $$GamesTableTableTableManager(_$AppDatabase db, $GamesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$GamesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$GamesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$GamesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> slug = const Value.absent(),
            Value<String> platform = const Value.absent(),
            Value<String?> coverUrl = const Value.absent(),
            Value<int> difficulty = const Value.absent(),
            Value<int> estimatedHours = const Value.absent(),
            Value<int> totalTrophies = const Value.absent(),
            Value<bool> hasMissables = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              GamesTableCompanion(
            id: id,
            name: name,
            slug: slug,
            platform: platform,
            coverUrl: coverUrl,
            difficulty: difficulty,
            estimatedHours: estimatedHours,
            totalTrophies: totalTrophies,
            hasMissables: hasMissables,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String name,
            required String slug,
            required String platform,
            Value<String?> coverUrl = const Value.absent(),
            required int difficulty,
            required int estimatedHours,
            required int totalTrophies,
            required bool hasMissables,
            Value<int> rowid = const Value.absent(),
          }) =>
              GamesTableCompanion.insert(
            id: id,
            name: name,
            slug: slug,
            platform: platform,
            coverUrl: coverUrl,
            difficulty: difficulty,
            estimatedHours: estimatedHours,
            totalTrophies: totalTrophies,
            hasMissables: hasMissables,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$GamesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $GamesTableTable,
    GamesTableData,
    $$GamesTableTableFilterComposer,
    $$GamesTableTableOrderingComposer,
    $$GamesTableTableAnnotationComposer,
    $$GamesTableTableCreateCompanionBuilder,
    $$GamesTableTableUpdateCompanionBuilder,
    (
      GamesTableData,
      BaseReferences<_$AppDatabase, $GamesTableTable, GamesTableData>
    ),
    GamesTableData,
    PrefetchHooks Function()>;
typedef $$TrophiesTableTableCreateCompanionBuilder = TrophiesTableCompanion
    Function({
  required String id,
  required String gameId,
  required String name,
  required String description,
  required String type,
  required bool isMissable,
  required bool isHidden,
  Value<String?> hint,
  required int orderIndex,
  Value<int> rowid,
});
typedef $$TrophiesTableTableUpdateCompanionBuilder = TrophiesTableCompanion
    Function({
  Value<String> id,
  Value<String> gameId,
  Value<String> name,
  Value<String> description,
  Value<String> type,
  Value<bool> isMissable,
  Value<bool> isHidden,
  Value<String?> hint,
  Value<int> orderIndex,
  Value<int> rowid,
});

class $$TrophiesTableTableFilterComposer
    extends Composer<_$AppDatabase, $TrophiesTableTable> {
  $$TrophiesTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isMissable => $composableBuilder(
      column: $table.isMissable, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get hint => $composableBuilder(
      column: $table.hint, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnFilters(column));
}

class $$TrophiesTableTableOrderingComposer
    extends Composer<_$AppDatabase, $TrophiesTableTable> {
  $$TrophiesTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get name => $composableBuilder(
      column: $table.name, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get type => $composableBuilder(
      column: $table.type, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isMissable => $composableBuilder(
      column: $table.isMissable, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isHidden => $composableBuilder(
      column: $table.isHidden, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get hint => $composableBuilder(
      column: $table.hint, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => ColumnOrderings(column));
}

class $$TrophiesTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrophiesTableTable> {
  $$TrophiesTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get description => $composableBuilder(
      column: $table.description, builder: (column) => column);

  GeneratedColumn<String> get type =>
      $composableBuilder(column: $table.type, builder: (column) => column);

  GeneratedColumn<bool> get isMissable => $composableBuilder(
      column: $table.isMissable, builder: (column) => column);

  GeneratedColumn<bool> get isHidden =>
      $composableBuilder(column: $table.isHidden, builder: (column) => column);

  GeneratedColumn<String> get hint =>
      $composableBuilder(column: $table.hint, builder: (column) => column);

  GeneratedColumn<int> get orderIndex => $composableBuilder(
      column: $table.orderIndex, builder: (column) => column);
}

class $$TrophiesTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TrophiesTableTable,
    TrophiesTableData,
    $$TrophiesTableTableFilterComposer,
    $$TrophiesTableTableOrderingComposer,
    $$TrophiesTableTableAnnotationComposer,
    $$TrophiesTableTableCreateCompanionBuilder,
    $$TrophiesTableTableUpdateCompanionBuilder,
    (
      TrophiesTableData,
      BaseReferences<_$AppDatabase, $TrophiesTableTable, TrophiesTableData>
    ),
    TrophiesTableData,
    PrefetchHooks Function()> {
  $$TrophiesTableTableTableManager(_$AppDatabase db, $TrophiesTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrophiesTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrophiesTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrophiesTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> gameId = const Value.absent(),
            Value<String> name = const Value.absent(),
            Value<String> description = const Value.absent(),
            Value<String> type = const Value.absent(),
            Value<bool> isMissable = const Value.absent(),
            Value<bool> isHidden = const Value.absent(),
            Value<String?> hint = const Value.absent(),
            Value<int> orderIndex = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              TrophiesTableCompanion(
            id: id,
            gameId: gameId,
            name: name,
            description: description,
            type: type,
            isMissable: isMissable,
            isHidden: isHidden,
            hint: hint,
            orderIndex: orderIndex,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String gameId,
            required String name,
            required String description,
            required String type,
            required bool isMissable,
            required bool isHidden,
            Value<String?> hint = const Value.absent(),
            required int orderIndex,
            Value<int> rowid = const Value.absent(),
          }) =>
              TrophiesTableCompanion.insert(
            id: id,
            gameId: gameId,
            name: name,
            description: description,
            type: type,
            isMissable: isMissable,
            isHidden: isHidden,
            hint: hint,
            orderIndex: orderIndex,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TrophiesTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TrophiesTableTable,
    TrophiesTableData,
    $$TrophiesTableTableFilterComposer,
    $$TrophiesTableTableOrderingComposer,
    $$TrophiesTableTableAnnotationComposer,
    $$TrophiesTableTableCreateCompanionBuilder,
    $$TrophiesTableTableUpdateCompanionBuilder,
    (
      TrophiesTableData,
      BaseReferences<_$AppDatabase, $TrophiesTableTable, TrophiesTableData>
    ),
    TrophiesTableData,
    PrefetchHooks Function()>;
typedef $$ProgressTableTableCreateCompanionBuilder = ProgressTableCompanion
    Function({
  required String trophyId,
  required String gameId,
  Value<bool> isCompleted,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$ProgressTableTableUpdateCompanionBuilder = ProgressTableCompanion
    Function({
  Value<String> trophyId,
  Value<String> gameId,
  Value<bool> isCompleted,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$ProgressTableTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressTableTable> {
  $$ProgressTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get trophyId => $composableBuilder(
      column: $table.trophyId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$ProgressTableTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressTableTable> {
  $$ProgressTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get trophyId => $composableBuilder(
      column: $table.trophyId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get gameId => $composableBuilder(
      column: $table.gameId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$ProgressTableTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressTableTable> {
  $$ProgressTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get trophyId =>
      $composableBuilder(column: $table.trophyId, builder: (column) => column);

  GeneratedColumn<String> get gameId =>
      $composableBuilder(column: $table.gameId, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProgressTableTableTableManager extends RootTableManager<
    _$AppDatabase,
    $ProgressTableTable,
    ProgressTableData,
    $$ProgressTableTableFilterComposer,
    $$ProgressTableTableOrderingComposer,
    $$ProgressTableTableAnnotationComposer,
    $$ProgressTableTableCreateCompanionBuilder,
    $$ProgressTableTableUpdateCompanionBuilder,
    (
      ProgressTableData,
      BaseReferences<_$AppDatabase, $ProgressTableTable, ProgressTableData>
    ),
    ProgressTableData,
    PrefetchHooks Function()> {
  $$ProgressTableTableTableManager(_$AppDatabase db, $ProgressTableTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> trophyId = const Value.absent(),
            Value<String> gameId = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgressTableCompanion(
            trophyId: trophyId,
            gameId: gameId,
            isCompleted: isCompleted,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String trophyId,
            required String gameId,
            Value<bool> isCompleted = const Value.absent(),
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              ProgressTableCompanion.insert(
            trophyId: trophyId,
            gameId: gameId,
            isCompleted: isCompleted,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$ProgressTableTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $ProgressTableTable,
    ProgressTableData,
    $$ProgressTableTableFilterComposer,
    $$ProgressTableTableOrderingComposer,
    $$ProgressTableTableAnnotationComposer,
    $$ProgressTableTableCreateCompanionBuilder,
    $$ProgressTableTableUpdateCompanionBuilder,
    (
      ProgressTableData,
      BaseReferences<_$AppDatabase, $ProgressTableTable, ProgressTableData>
    ),
    ProgressTableData,
    PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$GamesTableTableTableManager get gamesTable =>
      $$GamesTableTableTableManager(_db, _db.gamesTable);
  $$TrophiesTableTableTableManager get trophiesTable =>
      $$TrophiesTableTableTableManager(_db, _db.trophiesTable);
  $$ProgressTableTableTableManager get progressTable =>
      $$ProgressTableTableTableManager(_db, _db.progressTable);
}
