import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';

part 'banco_discere.g.dart';

@DataClassName('LinhaDeSessoes')
class RegistrosDeSessoes extends Table {
  IntColumn get id => integer()();
  IntColumn get total => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [RegistrosDeSessoes])
class BancoDiscere extends _$BancoDiscere {
  BancoDiscere([QueryExecutor? executor]) : super(executor ?? _abrir());

  @override
  int get schemaVersion => 1;

  static QueryExecutor _abrir() {
    return driftDatabase(
      name: 'discere',
      web: DriftWebOptions(
        sqlite3Wasm: Uri.parse('sqlite3.wasm'),
        driftWorker: Uri.parse('drift_worker.js'),
      ),
    );
  }
}
