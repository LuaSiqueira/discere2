import 'package:material_ui/material_ui.dart';

import '../../domain/text_rules.dart';
import 'dialogs.dart';

/// Campo de texto de um [SimpleFormPage].
class FormFieldSpec {
  const FormFieldSpec({
    required this.label,
    required this.icon,
    this.initial = '',
    this.validator,
    this.maxLength,
    this.maxLines = 1,
    this.hint,
  });

  final String label;
  final IconData icon;
  final String initial;
  final String? Function(String?)? validator;
  final int? maxLength;
  final int maxLines;
  final String? hint;
}

/// Valores preenchidos, na ordem dos campos.
class FormValues {
  const FormValues(this.texts);

  final List<String> texts;
}

/// Formulário de cadastro e edição com campos de ícone, rótulo e
/// validação. Bloqueia saída acidental quando há alterações e mantém o
/// texto digitado se a gravação falhar. Retorna `true` ao salvar.
class SimpleFormPage extends StatefulWidget {
  const SimpleFormPage({
    super.key,
    required this.title,
    required this.fields,
    required this.discardTitle,
    required this.onSave,
  });

  final String title;
  final List<FormFieldSpec> fields;
  final String discardTitle;

  /// Grava os valores. Pode lançar [ValidationException] com a mensagem
  /// que deve aparecer no formulário.
  final Future<void> Function(FormValues values) onSave;

  @override
  State<SimpleFormPage> createState() => _SimpleFormPageState();
}

class _SimpleFormPageState extends State<SimpleFormPage> {
  final _formKey = GlobalKey<FormState>();
  late final List<TextEditingController> _controllers = [
    for (final f in widget.fields) TextEditingController(text: f.initial),
  ];
  bool _saving = false;
  bool _saved = false;
  String? _serverError;

  bool get _isDirty {
    for (var i = 0; i < widget.fields.length; i++) {
      if (_controllers[i].text.trim() != widget.fields[i].initial.trim()) {
        return true;
      }
    }
    return false;
  }

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() => _serverError = null);
    if (!_formKey.currentState!.validate()) return;
    setState(() => _saving = true);
    try {
      await widget.onSave(FormValues([for (final c in _controllers) c.text]));
      _saved = true;
      if (mounted) Navigator.of(context).pop(true);
    } on ValidationException catch (e) {
      // A pessoa pode ter saído da tela enquanto a gravação acontecia.
      if (mounted) setState(() => _serverError = e.message);
    } catch (_) {
      // O texto digitado continua no formulário para nova tentativa.
      if (mounted) {
        setState(
          () => _serverError = 'Não foi possível salvar. Tente de novo.',
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope<bool>(
      canPop: _saved || !_isDirty || _saving,
      onPopInvokedWithResult: (didPop, _) async {
        if (didPop) return;
        final discard = await showConfirmDialog(
          context,
          title: widget.discardTitle,
          message: 'O que você digitou será perdido.',
          confirmLabel: 'Descartar',
          cancelLabel: 'Continuar editando',
        );
        if (discard && context.mounted) Navigator.of(context).pop(false);
      },
      child: Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: SafeArea(
          child: Form(
            key: _formKey,
            onChanged: () => setState(() {}),
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (var i = 0; i < widget.fields.length; i++) ...[
                  TextFormField(
                    controller: _controllers[i],
                    autofocus: i == 0,
                    textCapitalization: TextCapitalization.sentences,
                    maxLength: widget.fields[i].maxLength,
                    maxLines: widget.fields[i].maxLines,
                    decoration: InputDecoration(
                      labelText: widget.fields[i].label,
                      hintText: widget.fields[i].hint,
                      prefixIcon: Icon(widget.fields[i].icon),
                    ),
                    validator: widget.fields[i].validator,
                  ),
                  const SizedBox(height: 8),
                ],
                if (_serverError != null) ...[
                  const SizedBox(height: 8),
                  Text(
                    _serverError!,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: _saving ? null : _save,
                  icon: const Icon(Icons.check),
                  label: Text(_saving ? 'Salvando...' : 'Salvar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
