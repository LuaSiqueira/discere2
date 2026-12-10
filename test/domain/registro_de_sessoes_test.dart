import 'package:flutter_test/flutter_test.dart';

import 'package:discere2/domain/registro_de_sessoes.dart';

void main() {
  test('registrar soma 1 sem alterar o registro original', () {
    final antes = RegistroDeSessoes(2);
    final depois = antes.registrar();

    expect(depois.total, 3);
    expect(antes.total, 2);
  });

  test('total negativo é recusado', () {
    expect(() => RegistroDeSessoes(-1), throwsArgumentError);
  });
}
