import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:discere2/app/discere_app.dart';
import 'package:discere2/app/providers.dart';
import 'package:discere2/data/database/app_database.dart';

void main() {
  late AppDatabase db;

  // O Drift responde em tempo real e o teste de tela usa tempo simulado:
  // uma pausa real curta deixa as consultas terminarem antes de assentar.
  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 60)),
    );
    await tester.pumpAndSettle();
  }

  Future<void> start(WidgetTester tester) async {
    db = AppDatabase(NativeDatabase.memory());
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(db)],
        child: const DiscereApp(),
      ),
    );
    await settle(tester);
  }

  // Desmonta a árvore antes de fechar o banco para encerrar os streams.
  Future<void> stop(WidgetTester tester) async {
    await tester.runAsync(() async {
      await tester.pumpWidget(const SizedBox());
      await db.close();
    });
  }

  Future<void> tapAndWait(WidgetTester tester, Finder finder) async {
    await tester.runAsync(() async {
      await tester.tap(finder);
      await Future<void>.delayed(const Duration(milliseconds: 120));
    });
    await settle(tester);
  }

  testWidgets('lista vazia convida a criar a primeira matéria', (tester) async {
    await start(tester);

    expect(find.text('Nenhuma matéria ainda.'), findsOneWidget);
    expect(find.text('Nova matéria'), findsOneWidget);

    await stop(tester);
  });

  testWidgets('cria, abre, edita e arquiva uma matéria', (tester) async {
    await start(tester);

    await tester.tap(find.text('Nova matéria'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).first, 'Cálculo I');
    await tapAndWait(tester, find.text('Salvar'));

    expect(find.text('Cálculo I'), findsOneWidget);
    expect(find.text('Matéria criada.'), findsOneWidget);

    await tester.tap(find.text('Cálculo I'));
    await settle(tester);
    expect(find.text('Sem descrição.'), findsOneWidget);
    expect(find.text('Flashcards'), findsOneWidget);
    expect(find.text('Em breve'), findsNWidgets(5));

    await tester.tap(find.byTooltip('Editar matéria'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField).last, 'Limites');
    await tapAndWait(tester, find.text('Salvar'));
    expect(find.text('Limites'), findsOneWidget);

    await tester.tap(find.byTooltip('Arquivar matéria'));
    await tester.pumpAndSettle();
    await tapAndWait(tester, find.widgetWithText(FilledButton, 'Arquivar'));

    expect(find.text('Nenhuma matéria ainda.'), findsOneWidget);
    expect(find.text('Matéria arquivada.'), findsOneWidget);

    await tester.tap(find.byTooltip('Matérias arquivadas'));
    await settle(tester);
    await tapAndWait(tester, find.text('Restaurar'));
    expect(find.text('Nenhuma matéria arquivada.'), findsOneWidget);

    await stop(tester);
  });

  testWidgets('formulário não salva sem nome', (tester) async {
    await start(tester);

    await tester.tap(find.text('Nova matéria'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Salvar'));
    await tester.pumpAndSettle();

    expect(find.text('Informe o nome da matéria.'), findsOneWidget);

    await stop(tester);
  });
}
