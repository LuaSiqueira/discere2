import 'package:material_ui/material_ui.dart';

/// Identidade visual do DISCERE: azul-marinho e dourado, em duas versões.
/// "Marinho clássico" (claro) e "Marinho noturno" (escuro) seguem o tema do
/// aparelho. O dourado aparece só em botões, ícones e detalhes, nunca como
/// texto sobre fundo claro.
///
/// Todas as telas pegam cores e formas daqui; nenhuma tela define cor
/// própria. Fontes da marca entram na etapa 6.
abstract final class DiscereTheme {
  static const navy = Color(0xFF0B1F3A);
  static const gold = Color(0xFFD4AF37);
  static const nightGold = Color(0xFFE3B95B);

  static ThemeData get light => _build(_lightScheme);
  static ThemeData get dark => _build(_darkScheme);

  static final _lightScheme =
      ColorScheme.fromSeed(
        seedColor: navy,
        dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
      ).copyWith(
        primary: navy,
        onPrimary: Colors.white,
        primaryContainer: const Color(0xFFDCE3EE),
        onPrimaryContainer: navy,
        secondary: gold,
        onSecondary: navy,
        tertiary: gold,
        onTertiary: navy,
        surface: const Color(0xFFF5F7FA),
        onSurface: navy,
        onSurfaceVariant: const Color(0xFF475569),
        surfaceContainerLowest: Colors.white,
        surfaceContainerLow: Colors.white,
        outlineVariant: const Color(0xFFE2E8F0),
      );

  static final _darkScheme =
      ColorScheme.fromSeed(
        seedColor: navy,
        brightness: Brightness.dark,
        dynamicSchemeVariant: DynamicSchemeVariant.fidelity,
      ).copyWith(
        primary: nightGold,
        onPrimary: const Color(0xFF0A1628),
        primaryContainer: const Color(0xFF13233F),
        onPrimaryContainer: const Color(0xFFF3EFE4),
        secondary: nightGold,
        onSecondary: const Color(0xFF0A1628),
        tertiary: nightGold,
        onTertiary: const Color(0xFF0A1628),
        surface: const Color(0xFF0A1628),
        onSurface: const Color(0xFFF3EFE4),
        onSurfaceVariant: const Color(0xFFB4BED0),
        surfaceContainerLowest: const Color(0xFF13233F),
        surfaceContainerLow: const Color(0xFF13233F),
        outlineVariant: const Color(0xFF2A3B5C),
      );

  static ThemeData _build(ColorScheme scheme) {
    final dark = scheme.brightness == Brightness.dark;
    return ThemeData(
      colorScheme: scheme,
      scaffoldBackgroundColor: scheme.surface,
      appBarTheme: AppBarTheme(
        backgroundColor: dark ? scheme.surface : navy,
        foregroundColor: dark ? scheme.onSurface : Colors.white,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: scheme.surfaceContainerLow,
        elevation: 0,
        margin: EdgeInsets.zero,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: scheme.outlineVariant),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: dark ? nightGold : navy,
        foregroundColor: dark ? const Color(0xFF0A1628) : gold,
      ),
      inputDecorationTheme: const InputDecorationTheme(
        border: OutlineInputBorder(),
      ),
    );
  }
}
