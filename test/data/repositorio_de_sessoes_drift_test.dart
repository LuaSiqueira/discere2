import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:discere2/data/banco/banco_discere.dart';
import 'package:discere2/data/repositorio_de_sessoes_drift.dart';

void main() {
  late BancoDiscere banco;
  late RepositorioDeSessoesDrift repositorio;

  setUp(() {
    banco = BancoDiscere(NativeDatabase.memory());
    repositorio = RepositorioDeSessoesDrift(banco);
  });

  tearDown(() => banco.close());

  test('banco vazio carrega zero', () async {
    expect(await repositorio.carregar(), 0);
  });

  test('carrega o total que foi salvo', () async {
    await repositorio.salvar(5);

    expect(await repositorio.carregar(), 5);
  });

  test('salvar de novo substitui o total anterior', () async {
    await repositorio.salvar(5);
    await repositorio.salvar(6);

    expect(await repositorio.carregar(), 6);
  });
}
