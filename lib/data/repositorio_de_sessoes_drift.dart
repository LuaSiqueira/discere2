import 'package:drift/drift.dart';

import 'package:discere2/data/banco/banco_discere.dart';
import 'package:discere2/domain/repositorio_de_sessoes.dart';

class RepositorioDeSessoesDrift implements RepositorioDeSessoes {
  RepositorioDeSessoesDrift(this._banco);

  // Por enquanto existe um único contador; a etapa 4 troca por sessões reais.
  static const _idDoContador = 1;

  final BancoDiscere _banco;

  @override
  Future<int> carregar() async {
    final consulta = _banco.select(_banco.registrosDeSessoes)
      ..where((tabela) => tabela.id.equals(_idDoContador));
    final linha = await consulta.getSingleOrNull();
    return linha?.total ?? 0;
  }

  @override
  Future<void> salvar(int total) async {
    await _banco
        .into(_banco.registrosDeSessoes)
        .insertOnConflictUpdate(
          RegistrosDeSessoesCompanion(
            id: const Value(_idDoContador),
            total: Value(total),
          ),
        );
  }
}
