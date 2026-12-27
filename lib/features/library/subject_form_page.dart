import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/widgets/simple_form_page.dart';
import '../../domain/subject.dart';

/// Formulário de nova matéria ou de edição de [subject]. Retorna `true` ao
/// salvar.
class SubjectFormPage extends ConsumerWidget {
  const SubjectFormPage({super.key, this.subject});

  final Subject? subject;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final editing = subject;
    return SimpleFormPage(
      title: editing == null ? 'Nova matéria' : 'Editar matéria',
      discardTitle: editing == null
          ? 'Descartar matéria?'
          : 'Descartar alterações?',
      fields: [
        FormFieldSpec(
          label: 'Nome *',
          icon: Icons.menu_book_outlined,
          hint: 'Ex.: Cálculo I',
          initial: editing?.name ?? '',
          maxLength: SubjectName.maxLength,
          validator: SubjectName.validate,
        ),
        FormFieldSpec(
          label: 'Descrição (opcional)',
          icon: Icons.notes_outlined,
          initial: editing?.description ?? '',
          maxLength: SubjectDescription.maxLength,
          maxLines: 3,
        ),
      ],
      onSave: (values) async {
        final repository = ref.read(subjectRepositoryProvider);
        final [name, description] = values.texts;
        if (editing == null) {
          await repository.create(name: name, description: description);
        } else {
          await repository.update(
            editing.id,
            name: name,
            description: description,
          );
        }
      },
    );
  }
}
