import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/database/app_database.dart';
import '../data/repositories/subject_repository.dart';
import '../domain/subject.dart';

/// Banco único do app. Os testes trocam por um banco em memória.
final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final subjectRepositoryProvider = Provider<SubjectRepository>(
  (ref) => SubjectRepository(ref.watch(databaseProvider)),
);

final activeSubjectsProvider = StreamProvider<List<Subject>>(
  (ref) => ref.watch(subjectRepositoryProvider).watchActive(),
);

final archivedSubjectsProvider = StreamProvider<List<Subject>>(
  (ref) => ref.watch(subjectRepositoryProvider).watchArchived(),
);

final subjectProvider = StreamProvider.family<Subject?, String>(
  (ref, id) => ref.watch(subjectRepositoryProvider).watchById(id),
);
