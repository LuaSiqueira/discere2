/// Quantas sessões de estudo foram registradas. Imutável: registrar
/// devolve um registro novo em vez de alterar este.
class RegistroDeSessoes {
  RegistroDeSessoes(this.total) {
    if (total < 0) {
      throw ArgumentError.value(total, 'total', 'não pode ser negativo');
    }
  }

  final int total;

  RegistroDeSessoes registrar() => RegistroDeSessoes(total + 1);
}
