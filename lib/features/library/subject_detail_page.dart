import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/widgets/dialogs.dart';
import '../../core/widgets/state_views.dart';
import '../../domain/subject.dart';
import 'library_page.dart';
import 'subject_form_page.dart';

/// Detalhes de uma matéria, com editar e arquivar.
class SubjectDetailPage extends ConsumerWidget {
  const SubjectDetailPage({super.key, required this.subjectId});

  final String subjectId;

  Future<void> _edit(BuildContext context, Subject subject) async {
    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => SubjectFormPage(subject: subject)),
    );
    if (saved == true && context.mounted) {
      showSnack(context, 'Matéria atualizada.');
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final value = ref.watch(subjectProvider(subjectId));
    final subject = value.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(subject?.name ?? 'Matéria'),
        actions: [
          if (subject != null && !subject.isArchived) ...[
            IconButton(
              tooltip: 'Editar matéria',
              icon: const Icon(Icons.edit_outlined),
              onPressed: () => _edit(context, subject),
            ),
            IconButton(
              tooltip: 'Arquivar matéria',
              icon: const Icon(Icons.archive_outlined),
              onPressed: () async {
                if (await confirmArchiveSubject(context, ref, subject) &&
                    context.mounted) {
                  Navigator.of(context).pop();
                }
              },
            ),
          ],
        ],
      ),
      body: AsyncValueView<Subject?>(
        value: value,
        isEmpty: (subject) => subject == null,
        onRetry: () => ref.invalidate(subjectProvider(subjectId)),
        empty: const MessageView.empty(
          icon: Icons.search_off,
          title: 'Matéria não encontrada.',
        ),
        data: (subject) => _Details(subject: subject!),
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.subject});

  final Subject subject;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Card(
          clipBehavior: Clip.antiAlias,
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(width: 6, color: scheme.tertiary),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.menu_book_outlined,
                          size: 32,
                          color: scheme.tertiary,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          subject.name,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subject.description ?? 'Sem descrição.',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text('Conteúdo da matéria', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        for (final section in _sections) ...[
          _SectionTile(icon: section.icon, title: section.title),
          const SizedBox(height: 8),
        ],
      ],
    );
  }
}

/// Subpastas da matéria. Cada uma ganha tela própria quando o módulo
/// correspondente for construído; até lá aparecem como "Em breve".
const _sections = [
  (icon: Icons.topic_outlined, title: 'Assuntos'),
  (icon: Icons.style_outlined, title: 'Flashcards'),
  (icon: Icons.edit_note, title: 'Caderno'),
  (icon: Icons.quiz_outlined, title: 'Questões'),
  (icon: Icons.picture_as_pdf_outlined, title: 'PDFs'),
];

class _SectionTile extends StatelessWidget {
  const _SectionTile({required this.icon, required this.title});

  final IconData icon;
  final String title;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        enabled: false,
        leading: Icon(icon, color: scheme.tertiary),
        title: Text(title),
        trailing: const Chip(label: Text('Em breve')),
      ),
    );
  }
}
