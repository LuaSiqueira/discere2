import 'package:material_ui/material_ui.dart';

import '../features/library/library_page.dart';
import 'theme.dart';

class DiscereApp extends StatelessWidget {
  const DiscereApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DISCERE',
      debugShowCheckedModeBanner: false,
      theme: DiscereTheme.light,
      darkTheme: DiscereTheme.dark,
      // Textos dos componentes (menu, voltar, calendário, leitor de tela)
      // em português do Brasil.
      locale: const Locale('pt', 'BR'),
      supportedLocales: const [Locale('pt', 'BR')],
      localizationsDelegates: GlobalMaterialLocalizations.delegates,
      home: const LibraryPage(),
    );
  }
}
