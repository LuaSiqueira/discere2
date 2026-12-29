import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/widgets/dialogs.dart';
import '../../core/widgets/state_views.dart';
import '../../domain/subject.dart';
import 'archived_subjects_page.dart';
import 'subject_card.dart';
import 'subject_detail_page.dart';
import 'subject_form_page.dart';

/// Biblioteca: lista de matérias em cartões, com cadastro e arquivamento.
class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  Future<void> _openForm(BuildContext context) async {
    final saved = await Navigator.of(context)
        .push<bool>(MaterialPageRoute(builder: (_) => const SubjectFormPage()));
    if (saved == true && context.mounted) showSnack(context, 'Matéria criada.');
  }

  void _openSubject(BuildContext context, Subject subject) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SubjectDetailPage(subjectId: subject.id),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Matérias'),
        actions: [
          IconButton(
            tooltip: 'Matérias arquivadas',
            icon: const Icon(Icons.inventory_2_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute(builder: (_) => const ArchivedSubjectsPage()),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _openForm(context),
        icon: const Icon(Icons.add),
        label: const Text('Nova matéria'),
      ),
      body: AsyncValueView<List<Subject>>(
        value: ref.watch(activeSubjectsProvider),
        isEmpty: (subjects) => subjects.isEmpty,
        onRetry: () => ref.invalidate(activeSubjectsProvider),
        empty: const MessageView.empty(
          icon: Icons.local_library_outlined,
          title: 'Nenhuma matéria ainda.',
          message: 'Toque em "Nova matéria" para começar.',
        ),
        data: (subjects) => ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
          itemCount: subjects.length,
          separatorBuilder: (_, _) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final subject = subjects[index];
            return SubjectCard(
              subject: subject,
              onTap: () => _openSubject(context, subject),
            );
          },
        ),
      ),
    );
  }
}

/// Pede confirmação e arquiva [subject]. Retorna `true` se arquivou.
Future<bool> confirmArchiveSubject(
  BuildContext context,
  WidgetRef ref,
  Subject subject,
) async {
  final confirmed = await showConfirmDialog(
    context,
    title: 'Arquivar matéria?',
    message:
        '"${subject.name}" sairá da lista, mas nada será apagado. '
        'Você pode restaurá-la em "Matérias arquivadas".',
    confirmLabel: 'Arquivar',
  );
  if (!confirmed || !context.mounted) return false;
  return runWithFeedback(
    context,
    () => ref.read(subjectRepositoryProvider).archive(subject.id),
    success: 'Matéria arquivada.',
    failure: 'Não foi possível arquivar.',
  );
}
