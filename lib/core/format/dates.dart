/// Datas no formato brasileiro.
abstract final class DateText {
  /// 05/03/2026
  static String date(DateTime d) {
    final l = d.toLocal();
    return '${_two(l.day)}/${_two(l.month)}/${l.year}';
  }

  static String _two(int n) => n.toString().padLeft(2, '0');
}
