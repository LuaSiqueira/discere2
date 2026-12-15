// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'banco_discere.dart';

// ignore_for_file: type=lint
class $RegistrosDeSessoesTable extends RegistrosDeSessoes
    with TableInfo<$RegistrosDeSessoesTable, LinhaDeSessoes> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $RegistrosDeSessoesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _totalMeta = const VerificationMeta('total');
  @override
  late final GeneratedColumn<int> total = GeneratedColumn<int>(
    'total',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, total];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'registros_de_sessoes';
  @override
  VerificationContext validateIntegrity(
    Insertable<LinhaDeSessoes> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('total')) {
      context.handle(
        _totalMeta,
        total.isAcceptableOrUnknown(data['total']!, _totalMeta),
      );
    } else if (isInserting) {
      context.missing(_totalMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LinhaDeSessoes map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LinhaDeSessoes(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      total: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}total'],
      )!,
    );
  }

  @override
  $RegistrosDeSessoesTable createAlias(String alias) {
    return $RegistrosDeSessoesTable(attachedDatabase, alias);
  }
}

class LinhaDeSessoes extends DataClass implements Insertable<LinhaDeSessoes> {
  final int id;
  final int total;
  const LinhaDeSessoes({required this.id, required this.total});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['total'] = Variable<int>(total);
    return map;
  }

  RegistrosDeSessoesCompanion toCompanion(bool nullToAbsent) {
    return RegistrosDeSessoesCompanion(id: Value(id), total: Value(total));
  }

  factory LinhaDeSessoes.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LinhaDeSessoes(
      id: serializer.fromJson<int>(json['id']),
      total: serializer.fromJson<int>(json['total']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'total': serializer.toJson<int>(total),
    };
  }

  LinhaDeSessoes copyWith({int? id, int? total}) =>
      LinhaDeSessoes(id: id ?? this.id, total: total ?? this.total);
  LinhaDeSessoes copyWithCompanion(RegistrosDeSessoesCompanion data) {
    return LinhaDeSessoes(
      id: data.id.present ? data.id.value : this.id,
      total: data.total.present ? data.total.value : this.total,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LinhaDeSessoes(')
          ..write('id: $id, ')
          ..write('total: $total')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, total);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LinhaDeSessoes &&
          other.id == this.id &&
          other.total == this.total);
}

class RegistrosDeSessoesCompanion extends UpdateCompanion<LinhaDeSessoes> {
  final Value<int> id;
  final Value<int> total;
  const RegistrosDeSessoesCompanion({
    this.id = const Value.absent(),
    this.total = const Value.absent(),
  });
  RegistrosDeSessoesCompanion.insert({
    this.id = const Value.absent(),
    required int total,
  }) : total = Value(total);
  static Insertable<LinhaDeSessoes> custom({
    Expression<int>? id,
    Expression<int>? total,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (total != null) 'total': total,
    });
  }

  RegistrosDeSessoesCompanion copyWith({Value<int>? id, Value<int>? total}) {
    return RegistrosDeSessoesCompanion(
      id: id ?? this.id,
      total: total ?? this.total,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (total.present) {
      map['total'] = Variable<int>(total.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('RegistrosDeSessoesCompanion(')
          ..write('id: $id, ')
          ..write('total: $total')
          ..write(')'))
        .toString();
  }
}

abstract class _$BancoDiscere extends GeneratedDatabase {
  _$BancoDiscere(QueryExecutor e) : super(e);
  $BancoDiscereManager get managers => $BancoDiscereManager(this);
  late final $RegistrosDeSessoesTable registrosDeSessoes =
      $RegistrosDeSessoesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [registrosDeSessoes];
}

typedef $$RegistrosDeSessoesTableCreateCompanionBuilder =
    RegistrosDeSessoesCompanion Function({Value<int> id, required int total});
typedef $$RegistrosDeSessoesTableUpdateCompanionBuilder =
    RegistrosDeSessoesCompanion Function({Value<int> id, Value<int> total});

class $$RegistrosDeSessoesTableFilterComposer
    extends Composer<_$BancoDiscere, $RegistrosDeSessoesTable> {
  $$RegistrosDeSessoesTableFilterComposer({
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

  ColumnFilters<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnFilters(column),
  );
}

class $$RegistrosDeSessoesTableOrderingComposer
    extends Composer<_$BancoDiscere, $RegistrosDeSessoesTable> {
  $$RegistrosDeSessoesTableOrderingComposer({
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

  ColumnOrderings<int> get total => $composableBuilder(
    column: $table.total,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$RegistrosDeSessoesTableAnnotationComposer
    extends Composer<_$BancoDiscere, $RegistrosDeSessoesTable> {
  $$RegistrosDeSessoesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get total =>
      $composableBuilder(column: $table.total, builder: (column) => column);
}

class $$RegistrosDeSessoesTableTableManager
    extends
        RootTableManager<
          _$BancoDiscere,
          $RegistrosDeSessoesTable,
          LinhaDeSessoes,
          $$RegistrosDeSessoesTableFilterComposer,
          $$RegistrosDeSessoesTableOrderingComposer,
          $$RegistrosDeSessoesTableAnnotationComposer,
          $$RegistrosDeSessoesTableCreateCompanionBuilder,
          $$RegistrosDeSessoesTableUpdateCompanionBuilder,
          (
            LinhaDeSessoes,
            BaseReferences<
              _$BancoDiscere,
              $RegistrosDeSessoesTable,
              LinhaDeSessoes
            >,
          ),
          LinhaDeSessoes,
          PrefetchHooks Function()
        > {
  $$RegistrosDeSessoesTableTableManager(
    _$BancoDiscere db,
    $RegistrosDeSessoesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$RegistrosDeSessoesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$RegistrosDeSessoesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$RegistrosDeSessoesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<int> total = const Value.absent(),
          }) => RegistrosDeSessoesCompanion(id: id, total: total),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required int total,
          }) => RegistrosDeSessoesCompanion.insert(id: id, total: total),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$RegistrosDeSessoesTable, LinhaDeSessoes>(table),
                  BaseReferences<
                    _$BancoDiscere,
                    $RegistrosDeSessoesTable,
                    LinhaDeSessoes
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$RegistrosDeSessoesTableProcessedTableManager =
    ProcessedTableManager<
      _$BancoDiscere,
      $RegistrosDeSessoesTable,
      LinhaDeSessoes,
      $$RegistrosDeSessoesTableFilterComposer,
      $$RegistrosDeSessoesTableOrderingComposer,
      $$RegistrosDeSessoesTableAnnotationComposer,
      $$RegistrosDeSessoesTableCreateCompanionBuilder,
      $$RegistrosDeSessoesTableUpdateCompanionBuilder,
      (
        LinhaDeSessoes,
        BaseReferences<
          _$BancoDiscere,
          $RegistrosDeSessoesTable,
          LinhaDeSessoes
        >,
      ),
      LinhaDeSessoes,
      PrefetchHooks Function()
    >;

class $BancoDiscereManager {
  final _$BancoDiscere _db;
  $BancoDiscereManager(this._db);
  $$RegistrosDeSessoesTableTableManager get registrosDeSessoes =>
      $$RegistrosDeSessoesTableTableManager(_db, _db.registrosDeSessoes);
}
