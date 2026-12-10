import 'package:flutter/foundation.dart';

import 'package:discere2/domain/registro_de_sessoes.dart';
import 'package:discere2/domain/repositorio_de_sessoes.dart';

/// Coordena o caso de uso "registrar sessão" e avisa quem estiver
/// ouvindo (a tela) sempre que o total muda.
class ControladorDeSessoes extends ChangeNotifier {
  ControladorDeSessoes(this._repositorio);

  final RepositorioDeSessoes _repositorio;
  RegistroDeSessoes _registro = RegistroDeSessoes(0);

  int get total => _registro.total;

  Future<void> carregar() async {
    _registro = RegistroDeSessoes(await _repositorio.carregar());
    notifyListeners();
  }

  Future<void> registrarSessao() async {
    _registro = _registro.registrar();
    notifyListeners();
    await _repositorio.salvar(_registro.total);
  }
}
