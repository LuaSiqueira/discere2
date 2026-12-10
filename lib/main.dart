import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DiscereApp());
}

class DiscereApp extends StatelessWidget {
  const DiscereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DISCERE 2.0',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.indigo)),
      home: const TelaInicial(),
    );
  }
}

class TelaInicial extends StatefulWidget {
  const TelaInicial({super.key});

  @override
  State<TelaInicial> createState() => _TelaInicialState();
}

class _TelaInicialState extends State<TelaInicial> {
  int _sessoes = 0;

  void _registrarSessao() {
    setState(() {
      _sessoes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('DISCERE 2.0')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            const Text('Sessões de estudo hoje:'),
            Text(
              '$_sessoes',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _registrarSessao,
        tooltip: 'Registrar sessão',
        child: const Icon(Icons.add),
      ),
    );
  }
}
