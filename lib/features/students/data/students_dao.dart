import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/students.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

part 'students_dao.g.dart';

@DriftAccessor(tables: [Students])
class StudentsDao extends DatabaseAccessor<AppDatabase>
    with _$StudentsDaoMixin {
  StudentsDao(super.db);

  Stream<List<Student>> watchAllStudents() {
    logger.log('watchAllStudents');
    return select(students).watch();
  }

  Future<void> insert(StudentsCompanion student) async {
    await into(students).insert(student);
  }

  Future<void> updateStudent(Student student) async {
    await update(
      students,
    ).replace(student.copyWith(lastUpdatedAt: DateTime.now()));
  }

  Future<void> deleteStudentsById(List<String> studentIds) async {
    await batch((batch) {
      for (final studentId in studentIds) {
        batch.deleteWhere(students, (tbl) => tbl.id.equals(studentId));
      }
    });
  }
}
