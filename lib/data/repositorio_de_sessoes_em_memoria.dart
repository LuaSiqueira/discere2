import 'package:discere2/domain/repositorio_de_sessoes.dart';

/// Guarda o total só na memória: some ao fechar o app.
class RepositorioDeSessoesEmMemoria implements RepositorioDeSessoes {
  int _total = 0;

  @override
  Future<int> carregar() async => _total;

  @override
  Future<void> salvar(int total) async {
    _total = total;
  }
}
