import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

import 'app_database.steps.dart';
import 'tables.dart';

part 'app_database.g.dart';

/// Banco local do DISCERE (SQLite via Drift).
///
/// Regras de evolução do schema:
/// * toda mudança aumenta [schemaVersion] e ganha um passo de migração;
/// * o schema de cada versão é exportado em `drift_schemas/` com
///   `dart run drift_dev make-migrations`, que também gera os testes;
/// * nunca apagar a base do estudante para resolver incompatibilidade.
@DriftDatabase(tables: [Subjects])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? _openConnection());

  @override
  int get schemaVersion => 2;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: stepByStep(
      // v2: o contador provisório da etapa 3 dá lugar às matérias.
      from1To2: (m, schema) async {
        await m.deleteTable('registros_de_sessoes');
        await m.createTable(schema.subjects);
      },
    ),
  );

  static QueryExecutor _openConnection() {
    return driftDatabase(
      name: 'discere',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
