import 'package:flutter_test/flutter_test.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';
import 'package:discere2/data/repositorio_de_sessoes_em_memoria.dart';

void main() {
  test('registrarSessao soma 1 e salva no repositório', () async {
    final repositorio = RepositorioDeSessoesEmMemoria();
    final controlador = ControladorDeSessoes(repositorio);
    await controlador.carregar();

    await controlador.registrarSessao();

    expect(controlador.total, 1);
    expect(await repositorio.carregar(), 1);
  });
}
