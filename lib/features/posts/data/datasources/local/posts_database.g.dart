// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'posts_database.dart';

// ignore_for_file: type=lint
class $CachedPostsTableTable extends CachedPostsTable
    with TableInfo<$CachedPostsTableTable, CachedPostsTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedPostsTableTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, title];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_posts_table';
  @override
  VerificationContext validateIntegrity(
    Insertable<CachedPostsTableData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CachedPostsTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedPostsTableData(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
    );
  }

  @override
  $CachedPostsTableTable createAlias(String alias) {
    return $CachedPostsTableTable(attachedDatabase, alias);
  }
}

class CachedPostsTableData extends DataClass
    implements Insertable<CachedPostsTableData> {
  final int id;
  final String title;
  const CachedPostsTableData({required this.id, required this.title});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    return map;
  }

  CachedPostsTableCompanion toCompanion(bool nullToAbsent) {
    return CachedPostsTableCompanion(id: Value(id), title: Value(title));
  }

  factory CachedPostsTableData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedPostsTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
    };
  }

  CachedPostsTableData copyWith({int? id, String? title}) =>
      CachedPostsTableData(id: id ?? this.id, title: title ?? this.title);
  CachedPostsTableData copyWithCompanion(CachedPostsTableCompanion data) {
    return CachedPostsTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedPostsTableData(')
          ..write('id: $id, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedPostsTableData &&
          other.id == this.id &&
          other.title == this.title);
}

class CachedPostsTableCompanion extends UpdateCompanion<CachedPostsTableData> {
  final Value<int> id;
  final Value<String> title;
  const CachedPostsTableCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
  });
  CachedPostsTableCompanion.insert({
    this.id = const Value.absent(),
    required String title,
  }) : title = Value(title);
  static Insertable<CachedPostsTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
    });
  }

  CachedPostsTableCompanion copyWith({Value<int>? id, Value<String>? title}) {
    return CachedPostsTableCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedPostsTableCompanion(')
          ..write('id: $id, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }
}

abstract class _$PostsDatabase extends GeneratedDatabase {
  _$PostsDatabase(QueryExecutor e) : super(e);
  $PostsDatabaseManager get managers => $PostsDatabaseManager(this);
  late final $CachedPostsTableTable cachedPostsTable = $CachedPostsTableTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [cachedPostsTable];
}

typedef $$CachedPostsTableTableCreateCompanionBuilder =
    CachedPostsTableCompanion Function({Value<int> id, required String title});
typedef $$CachedPostsTableTableUpdateCompanionBuilder =
    CachedPostsTableCompanion Function({Value<int> id, Value<String> title});

class $$CachedPostsTableTableFilterComposer
    extends Composer<_$PostsDatabase, $CachedPostsTableTable> {
  $$CachedPostsTableTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CachedPostsTableTableOrderingComposer
    extends Composer<_$PostsDatabase, $CachedPostsTableTable> {
  $$CachedPostsTableTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CachedPostsTableTableAnnotationComposer
    extends Composer<_$PostsDatabase, $CachedPostsTableTable> {
  $$CachedPostsTableTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);
}

class $$CachedPostsTableTableTableManager
    extends
        RootTableManager<
          _$PostsDatabase,
          $CachedPostsTableTable,
          CachedPostsTableData,
          $$CachedPostsTableTableFilterComposer,
          $$CachedPostsTableTableOrderingComposer,
          $$CachedPostsTableTableAnnotationComposer,
          $$CachedPostsTableTableCreateCompanionBuilder,
          $$CachedPostsTableTableUpdateCompanionBuilder,
          (
            CachedPostsTableData,
            BaseReferences<
              _$PostsDatabase,
              $CachedPostsTableTable,
              CachedPostsTableData
            >,
          ),
          CachedPostsTableData,
          PrefetchHooks Function()
        > {
  $$CachedPostsTableTableTableManager(
    _$PostsDatabase db,
    $CachedPostsTableTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedPostsTableTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedPostsTableTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedPostsTableTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> title = const Value.absent(),
              }) => CachedPostsTableCompanion(id: id, title: title),
          createCompanionCallback:
              ({Value<int> id = const Value.absent(), required String title}) =>
                  CachedPostsTableCompanion.insert(id: id, title: title),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CachedPostsTableTableProcessedTableManager =
    ProcessedTableManager<
      _$PostsDatabase,
      $CachedPostsTableTable,
      CachedPostsTableData,
      $$CachedPostsTableTableFilterComposer,
      $$CachedPostsTableTableOrderingComposer,
      $$CachedPostsTableTableAnnotationComposer,
      $$CachedPostsTableTableCreateCompanionBuilder,
      $$CachedPostsTableTableUpdateCompanionBuilder,
      (
        CachedPostsTableData,
        BaseReferences<
          _$PostsDatabase,
          $CachedPostsTableTable,
          CachedPostsTableData
        >,
      ),
      CachedPostsTableData,
      PrefetchHooks Function()
    >;

class $PostsDatabaseManager {
  final _$PostsDatabase _db;
  $PostsDatabaseManager(this._db);
  $$CachedPostsTableTableTableManager get cachedPostsTable =>
      $$CachedPostsTableTableTableManager(_db, _db.cachedPostsTable);
}
