import 'package:material_ui/material_ui.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';
import 'package:discere2/presentation/tela_inicial.dart';

class DiscereApp extends StatelessWidget {
  const DiscereApp({super.key, required this.controlador});

  final ControladorDeSessoes controlador;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DISCERE 2.0',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigo)),
      home: TelaInicial(controlador: controlador),
    );
  }
}
