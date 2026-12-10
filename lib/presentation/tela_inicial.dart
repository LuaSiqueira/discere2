import 'package:material_ui/material_ui.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';

class TelaInicial extends StatelessWidget {
  const TelaInicial({super.key, required this.controlador});

  final ControladorDeSessoes controlador;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DISCERE 2.0')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('Sessões de estudo hoje:'),
            ListenableBuilder(
              listenable: controlador,
              builder: (context, _) => Text(
                '${controlador.total}',
                style: Theme.of(context).textTheme.headlineMedium,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: controlador.registrarSessao,
        tooltip: 'Registrar sessão',
        child: const Icon(Icons.add),
      ),
    );
  }
}
