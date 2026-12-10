import 'package:material_ui/material_ui.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';
import 'package:discere2/data/repositorio_de_sessoes_em_memoria.dart';
import 'package:discere2/presentation/discere_app.dart';

Future<void> main() async {
  final controlador = ControladorDeSessoes(RepositorioDeSessoesEmMemoria());
  await controlador.carregar();
  runApp(DiscereApp(controlador: controlador));
}
