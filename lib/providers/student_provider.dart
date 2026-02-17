import 'package:hooks_riverpod/hooks_riverpod.dart';

import '../models/student/student_filter.dart';
import '../models/student/student_model.dart';
import '../repository/student_repository.dart';
import 'database_provider.dart';

final studentRepositoryProvider = Provider(
  (ref) => StudentRepository(ref.watch(databaseProvider)),
);

final studentListProvider =
    StreamProvider.family<List<StudentListModel>, StudentFilter>((ref, filter) {
      return ref
          .watch(studentRepositoryProvider)
          .watchStudents(
            search: filter.search,
            academicYearId: filter.academicYearId,
            classId: filter.classId,
            sectionId: filter.sectionId,
          );
    });
