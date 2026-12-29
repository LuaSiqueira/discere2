import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/providers.dart';
import '../../core/format/dates.dart';
import '../../core/widgets/dialogs.dart';
import '../../core/widgets/state_views.dart';
import '../../domain/subject.dart';

/// Matérias arquivadas, com opção de restaurar.
class ArchivedSubjectsPage extends ConsumerWidget {
  const ArchivedSubjectsPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text('Matérias arquivadas')),
      body: AsyncValueView<List<Subject>>(
        value: ref.watch(archivedSubjectsProvider),
        isEmpty: (subjects) => subjects.isEmpty,
        onRetry: () => ref.invalidate(archivedSubjectsProvider),
        empty: const MessageView.empty(
          icon: Icons.inventory_2_outlined,
          title: 'Nenhuma matéria arquivada.',
        ),
        data: (subjects) => ListView.builder(
          itemCount: subjects.length,
          itemBuilder: (context, index) {
            final subject = subjects[index];
            return ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(subject.name),
              subtitle: Text(
                'Arquivada em ${DateText.date(subject.archivedAt!)}',
              ),
              trailing: TextButton.icon(
                onPressed: () => runWithFeedback(
                  context,
                  () =>
                      ref.read(subjectRepositoryProvider).unarchive(subject.id),
                  success: 'Matéria restaurada.',
                  failure: 'Não foi possível restaurar.',
                ),
                icon: const Icon(Icons.unarchive_outlined),
                label: const Text('Restaurar'),
              ),
            );
          },
        ),
      ),
    );
  }
}
