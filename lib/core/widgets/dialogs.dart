import 'package:material_ui/material_ui.dart';

import '../../domain/text_rules.dart';

/// Confirmação padrão com [AlertDialog]. Retorna `true` só quando o
/// estudante confirma.
Future<bool> showConfirmDialog(
  BuildContext context, {
  required String title,
  required String message,
  required String confirmLabel,
  String cancelLabel = 'Cancelar',
}) async {
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(false),
          child: Text(cancelLabel),
        ),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(confirmLabel),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}

/// Mensagem curta no rodapé.
void showSnack(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..removeCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

/// Executa [action] e mostra [success] ou uma mensagem de falha.
/// Erros de validação aparecem com a mensagem da regra.
Future<bool> runWithFeedback(
  BuildContext context,
  Future<void> Function() action, {
  String? success,
  required String failure,
}) async {
  try {
    await action();
    if (success != null && context.mounted) showSnack(context, success);
    return true;
  } on ValidationException catch (e) {
    if (context.mounted) showSnack(context, e.message);
    return false;
  } catch (_) {
    if (context.mounted) showSnack(context, failure);
    return false;
  }
}
