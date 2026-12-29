/// Regras de texto comuns aos formulários.
abstract final class TextRules {
  /// Remove espaços nas pontas e colapsa espaços repetidos.
  static String normalize(String raw) =>
      raw.trim().replaceAll(RegExp(r'\s+'), ' ');

  /// Texto opcional: vazio ou só espaços vira `null`.
  static String? optional(String? raw) {
    final value = raw?.trim();
    return (value == null || value.isEmpty) ? null : value;
  }

  /// Valida um campo obrigatório. Retorna a mensagem de erro ou `null`.
  static String? required(
    String? raw, {
    required String emptyMessage,
    required int maxLength,
  }) {
    final value = normalize(raw ?? '');
    if (value.isEmpty) return emptyMessage;
    if (value.length > maxLength) return 'Use no máximo $maxLength caracteres.';
    return null;
  }

  /// Chave de comparação sem acentos e sem diferenciar maiúsculas, usada
  /// na ordenação e na detecção de nomes repetidos.
  static String fold(String raw) {
    final lower = normalize(raw).toLowerCase();
    final buffer = StringBuffer();
    for (final rune in lower.runes) {
      final char = String.fromCharCode(rune);
      buffer.write(_accents[char] ?? char);
    }
    return buffer.toString();
  }

  static const _accents = {
    'á': 'a', 'à': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', //
    'é': 'e', 'è': 'e', 'ê': 'e', 'ë': 'e', //
    'í': 'i', 'ì': 'i', 'î': 'i', 'ï': 'i', //
    'ó': 'o', 'ò': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', //
    'ú': 'u', 'ù': 'u', 'û': 'u', 'ü': 'u', //
    'ç': 'c', 'ñ': 'n',
  };
}

/// Erro de validação de regra de domínio.
class ValidationException implements Exception {
  const ValidationException(this.message);

  final String message;

  @override
  String toString() => message;
}
