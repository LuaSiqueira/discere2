/// Contrato de armazenamento. Quem guarda (memória, banco, nuvem)
/// implementa esta interface; o resto do app só conhece o contrato.
abstract interface class RepositorioDeSessoes {
  Future<int> carregar();

  Future<void> salvar(int total);
}
