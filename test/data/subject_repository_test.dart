import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:discere2/data/database/app_database.dart';
import 'package:discere2/data/repositories/subject_repository.dart';
import 'package:discere2/domain/subject.dart';

void main() {
  late AppDatabase db;
  late SubjectRepository repository;
  var now = DateTime.utc(2026, 12, 1, 10);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    repository = SubjectRepository(db, clock: () => now);
  });

  tearDown(() => db.close());

  test('cria matéria com UUID, nome normalizado e datas', () async {
    final subject = await repository.create(
      name: '  Álgebra   Linear ',
      description: '   ',
    );

    expect(subject.id, matches(RegExp(r'^[0-9a-f-]{36}$')));
    expect(subject.name, 'Álgebra Linear');
    expect(subject.description, isNull);
    expect(subject.createdAt, now);
    expect(subject.isArchived, isFalse);

    final stored = await repository.watchActive().first;
    expect(stored.single.id, subject.id);
    expect(stored.single.createdAt.isAtSameMomentAs(now), isTrue);
  });

  test('gera identificadores diferentes para cada matéria', () async {
    final a = await repository.create(name: 'História');
    final b = await repository.create(name: 'Geografia');
    expect(a.id, isNot(b.id));
  });

  test('rejeita nome inválido sem gravar nada', () async {
    await expectLater(
      repository.create(name: '   '),
      throwsA(isA<ValidationException>()),
    );
    expect(await repository.watchActive().first, isEmpty);
  });

  test('impede nome repetido entre matérias ativas', () async {
    await repository.create(name: 'Álgebra');
    await expectLater(
      repository.create(name: '  algebra '),
      throwsA(isA<ValidationException>()),
    );
    expect(await repository.watchActive().first, hasLength(1));
  });

  test('permite reutilizar o nome de uma matéria arquivada', () async {
    final old = await repository.create(name: 'Redação');
    await repository.archive(old.id);
    final reused = await repository.create(name: 'Redação');
    expect(reused.id, isNot(old.id));
  });

  test('lista em ordem alfabética ignorando acentos e maiúsculas', () async {
    await repository.create(name: 'química');
    await repository.create(name: 'Zoologia');
    await repository.create(name: 'Álgebra');
    await repository.create(name: 'Biologia');

    final names = (await repository.watchActive().first).map((s) => s.name);
    expect(names, ['Álgebra', 'Biologia', 'química', 'Zoologia']);
  });

  test('editar troca nome e descrição e atualiza a data', () async {
    final subject = await repository.create(name: 'Fisica');
    now = now.add(const Duration(hours: 1));

    await repository.update(
      subject.id,
      name: 'Física',
      description: 'Mecânica',
    );

    final edited = (await repository.watchById(subject.id).first)!;
    expect(edited.name, 'Física');
    expect(edited.description, 'Mecânica');
    expect(edited.updatedAt.isAtSameMomentAs(now), isTrue);
    expect(edited.createdAt.isBefore(now), isTrue);
  });

  test('editar sem mudar o nome não acusa repetição', () async {
    final subject = await repository.create(name: 'Artes');
    await repository.update(subject.id, name: 'artes', description: null);
    expect((await repository.watchById(subject.id).first)!.name, 'artes');
  });

  test('arquivar esconde da lista sem apagar o registro', () async {
    final subject = await repository.create(name: 'Filosofia');
    now = now.add(const Duration(hours: 1));

    await repository.archive(subject.id);

    expect(await repository.watchActive().first, isEmpty);
    final archived = await repository.watchArchived().first;
    expect(archived.single.archivedAt!.isAtSameMomentAs(now), isTrue);
  });

  test('restaurar devolve a matéria à lista', () async {
    final subject = await repository.create(name: 'Sociologia');
    await repository.archive(subject.id);

    await repository.unarchive(subject.id);

    expect(await repository.watchArchived().first, isEmpty);
    expect((await repository.watchActive().first).single.id, subject.id);
  });

  test('não restaura se já houver ativa com o mesmo nome', () async {
    final old = await repository.create(name: 'Inglês');
    await repository.archive(old.id);
    await repository.create(name: 'Ingles');

    await expectLater(
      repository.unarchive(old.id),
      throwsA(isA<ValidationException>()),
    );
    expect(await repository.watchArchived().first, hasLength(1));
  });
}
