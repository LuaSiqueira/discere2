import 'package:flutter_test/flutter_test.dart';

import 'package:discere2/domain/subject.dart';
import 'package:discere2/domain/text_rules.dart';

void main() {
  group('SubjectName', () {
    test('exige nome', () {
      expect(SubjectName.validate('   '), 'Informe o nome da matéria.');
      expect(SubjectName.validate(null), 'Informe o nome da matéria.');
    });

    test('aceita até 80 caracteres', () {
      expect(SubjectName.validate('a' * 80), isNull);
      expect(SubjectName.validate('a' * 81), 'Use no máximo 80 caracteres.');
    });

    test('conta o tamanho depois de normalizar os espaços', () {
      expect(SubjectName.validate('  ${'a' * 80}  '), isNull);
    });

    test('normaliza espaços nas pontas e repetidos', () {
      expect(SubjectName.normalize('  Álgebra   Linear '), 'Álgebra Linear');
    });
  });

  group('TextRules', () {
    test('texto opcional vazio vira null', () {
      expect(TextRules.optional('   '), isNull);
      expect(TextRules.optional(null), isNull);
      expect(TextRules.optional(' Revisar '), 'Revisar');
    });

    test('fold ignora acentos e maiúsculas', () {
      expect(TextRules.fold('  ÁLGEBRA  Linear'), 'algebra linear');
      expect(TextRules.fold('Ação'), TextRules.fold('acao'));
    });
  });

  test('matéria com archivedAt está arquivada', () {
    final now = DateTime.utc(2026, 12, 1);
    final subject = Subject(
      id: '1',
      name: 'História',
      createdAt: now,
      updatedAt: now,
      archivedAt: now,
    );
    expect(subject.isArchived, isTrue);
  });
}
