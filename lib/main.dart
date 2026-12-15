import 'package:material_ui/material_ui.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';
import 'package:discere2/data/banco/banco_discere.dart';
import 'package:discere2/data/repositorio_de_sessoes_drift.dart';
import 'package:discere2/presentation/discere_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final banco = BancoDiscere();
  final controlador = ControladorDeSessoes(RepositorioDeSessoesDrift(banco));
  await controlador.carregar();
  runApp(DiscereApp(controlador: controlador));
}
