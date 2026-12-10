import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:discere2/application/controlador_de_sessoes.dart';
import 'package:discere2/data/repositorio_de_sessoes_em_memoria.dart';
import 'package:discere2/presentation/discere_app.dart';

void main() {
  testWidgets('registrar sessão soma 1 ao contador', (tester) async {
    final controlador = ControladorDeSessoes(RepositorioDeSessoesEmMemoria());
    await tester.pumpWidget(DiscereApp(controlador: controlador));

    expect(find.text('0'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });
}
