import 'text_rules.dart';

export 'text_rules.dart' show ValidationException;

/// Matéria de estudo, independente de como é armazenada.
class Subject {
  const Subject({
    required this.id,
    required this.name,
    this.description,
    this.isDemo = false,
    required this.createdAt,
    required this.updatedAt,
    this.archivedAt,
  });

  final String id;
  final String name;
  final String? description;

  /// Conteúdo de demonstração, mostrado com o selo "Exemplo".
  final bool isDemo;
  final DateTime createdAt;
  final DateTime updatedAt;
  final DateTime? archivedAt;

  bool get isArchived => archivedAt != null;
}

/// Regras do nome de uma matéria.
abstract final class SubjectName {
  static const maxLength = 80;

  static String normalize(String raw) => TextRules.normalize(raw);

  /// Retorna a mensagem de erro, ou `null` quando o nome é válido.
  static String? validate(String? raw) => TextRules.required(
    raw,
    emptyMessage: 'Informe o nome da matéria.',
    maxLength: maxLength,
  );
}

/// Regras da descrição de uma matéria.
abstract final class SubjectDescription {
  static const maxLength = 500;
}
