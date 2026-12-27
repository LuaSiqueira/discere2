import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';

import '../../domain/subject.dart';
import '../../domain/text_rules.dart';
import '../database/app_database.dart';

/// Acesso às matérias no banco local. A interface nunca executa SQL.
class SubjectRepository {
  SubjectRepository(this._db, {DateTime Function()? clock, Uuid? uuid})
    : _clock = clock ?? DateTime.now,
      _uuid = uuid ?? const Uuid();

  final AppDatabase _db;
  final DateTime Function() _clock;
  final Uuid _uuid;

  /// Matérias não arquivadas, em ordem alfabética sem acentos.
  Stream<List<Subject>> watchActive() => _watch(archived: false);

  /// Matérias arquivadas, em ordem alfabética sem acentos.
  Stream<List<Subject>> watchArchived() => _watch(archived: true);

  /// Uma matéria (arquivada ou não); `null` se não existir.
  Stream<Subject?> watchById(String id) {
    final query = _db.select(_db.subjects)..where((s) => s.id.equals(id));
    return query.watchSingleOrNull().map(
      (row) => row == null ? null : toDomain(row),
    );
  }

  Stream<List<Subject>> _watch({required bool archived}) {
    final query = _db.select(_db.subjects)
      ..where(
        (s) => archived ? s.archivedAt.isNotNull() : s.archivedAt.isNull(),
      );
    // O SQLite ordena "Álgebra" depois de "Zoologia"; a ordem fica no Dart.
    return query.watch().map(
      (rows) => rows.map(toDomain).toList()
        ..sort(
          (a, b) => TextRules.fold(a.name).compareTo(TextRules.fold(b.name)),
        ),
    );
  }

  Future<Subject> create({
    required String name,
    String? description,
    bool isDemo = false,
  }) async {
    final normalized = await _validName(name);
    final now = _clock();
    final row = SubjectRow(
      id: _uuid.v4(),
      name: normalized,
      description: TextRules.optional(description),
      isDemo: isDemo,
      createdAt: now,
      updatedAt: now,
    );
    await _db.into(_db.subjects).insert(row);
    return toDomain(row);
  }

  /// Altera nome e descrição, com as mesmas regras do cadastro.
  Future<void> update(
    String id, {
    required String name,
    String? description,
  }) async {
    final normalized = await _validName(name, ignoreId: id);
    await (_db.update(_db.subjects)..where((s) => s.id.equals(id))).write(
      SubjectsCompanion(
        name: Value(normalized),
        description: Value(TextRules.optional(description)),
        updatedAt: Value(_clock()),
      ),
    );
  }

  /// Arquiva sem apagar, preservando o histórico ligado à matéria.
  Future<void> archive(String id) async {
    final now = _clock();
    await (_db.update(_db.subjects)..where((s) => s.id.equals(id))).write(
      SubjectsCompanion(archivedAt: Value(now), updatedAt: Value(now)),
    );
  }

  /// Volta a matéria para a lista. Bloqueia se já houver uma ativa com o
  /// mesmo nome, para não criar duplicidade.
  Future<void> unarchive(String id) async {
    final row = await (_db.select(
      _db.subjects,
    )..where((s) => s.id.equals(id))).getSingle();
    if (await _hasActiveNamed(row.name, ignoreId: id)) {
      throw const ValidationException(
        'Já existe uma matéria ativa com esse nome. Renomeie uma delas antes.',
      );
    }
    await (_db.update(_db.subjects)..where((s) => s.id.equals(id))).write(
      SubjectsCompanion(
        archivedAt: const Value(null),
        updatedAt: Value(_clock()),
      ),
    );
  }

  Future<String> _validName(String name, {String? ignoreId}) async {
    final error = SubjectName.validate(name);
    if (error != null) throw ValidationException(error);
    final normalized = SubjectName.normalize(name);
    if (await _hasActiveNamed(normalized, ignoreId: ignoreId)) {
      throw const ValidationException('Já existe uma matéria com esse nome.');
    }
    return normalized;
  }

  /// Evita duplicidade acidental: compara sem maiúsculas nem acentos.
  Future<bool> _hasActiveNamed(String name, {String? ignoreId}) async {
    final key = TextRules.fold(name);
    final query = _db.selectOnly(_db.subjects)
      ..addColumns([_db.subjects.id, _db.subjects.name])
      ..where(_db.subjects.archivedAt.isNull());
    final rows = await query.get();
    return rows.any(
      (r) =>
          r.read(_db.subjects.id) != ignoreId &&
          TextRules.fold(r.read(_db.subjects.name)!) == key,
    );
  }

  static Subject toDomain(SubjectRow row) => Subject(
    id: row.id,
    name: row.name,
    description: row.description,
    isDemo: row.isDemo,
    createdAt: row.createdAt,
    updatedAt: row.updatedAt,
    archivedAt: row.archivedAt,
  );
}
