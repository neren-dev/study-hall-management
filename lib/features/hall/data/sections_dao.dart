import 'package:drift/drift.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/data/db/table/sections.dart';
import 'package:study_hall_management/features/hall/models/hall_data.dart';

part 'sections_dao.g.dart';

@DriftAccessor(tables: [Sections])
class SectionsDao extends DatabaseAccessor<AppDatabase>
    with _$SectionsDaoMixin {
  SectionsDao(super.db);

  Future<void> insert(SectionsCompanion section) async {
    await into(sections).insert(section);
  }

  Future<void> updateSection(Section section) async {
    await update(sections).replace(section);
  }

  Future<void> updateManySections(List<Section> sectionsToUpdate) async {
    await batch((batch) {
      batch.replaceAll(sections, sectionsToUpdate);
    });
  }

  Future<void> deleteSection(SectionLayout section) async {
    await (delete(sections)..whereSamePrimaryKey(section.section)).go();
  }
}
