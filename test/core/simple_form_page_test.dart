import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:discere2/core/widgets/simple_form_page.dart';
import 'package:discere2/domain/text_rules.dart';

String? _required(String? value) =>
    (value == null || value.trim().isEmpty) ? 'Informe o nome.' : null;

void main() {
  // Abre o formulário a partir de outra tela, como no app, para que o
  // botão de voltar exista.
  Future<void> open(
    WidgetTester tester,
    Future<void> Function(FormValues values) onSave,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<bool>(
                  builder: (_) => SimpleFormPage(
                    title: 'Nova matéria',
                    discardTitle: 'Descartar matéria?',
                    fields: const [
                      FormFieldSpec(
                        label: 'Nome *',
                        icon: Icons.menu_book_outlined,
                        validator: _required,
                      ),
                    ],
                    onSave: onSave,
                  ),
                ),
              ),
              child: const Text('Abrir'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Abrir'));
    await tester.pumpAndSettle();
  }

  // Começa a salvar, sai da tela e só então a gravação termina com erro.
  Future<void> leaveWhileSaving(WidgetTester tester, Object error) async {
    final saving = Completer<void>();
    await open(tester, (_) => saving.future);
    await tester.enterText(find.byType(TextFormField), 'Cálculo I');
    await tester.tap(find.text('Salvar'));
    await tester.pump();
    expect(find.text('Salvando...'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Abrir'), findsOneWidget);

    saving.completeError(error);
    await tester.pumpAndSettle();
  }

  testWidgets('sair durante a gravação e ela falhar não quebra o app', (
    tester,
  ) async {
    await leaveWhileSaving(tester, Exception('sem conexão'));
    expect(tester.takeException(), isNull);
  });

  testWidgets('sair durante a gravação e o nome ser recusado não quebra', (
    tester,
  ) async {
    await leaveWhileSaving(
      tester,
      const ValidationException('Já existe uma matéria com esse nome.'),
    );
    expect(tester.takeException(), isNull);
  });
}
