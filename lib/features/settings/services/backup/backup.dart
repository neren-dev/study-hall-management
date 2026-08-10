import 'dart:convert';

import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/settings/services/backup/backup_table_enum.dart';
import 'package:study_hall_management/features/shared/logic/utils/formatters.dart';
import 'backup_export.dart';

class DatabaseBackupService {
  final AppDatabase db;

  const DatabaseBackupService(this.db);

  Future<Map<String, dynamic>> buildBackup(DateTime currentTime) async {
    return {
      ExtraBackupData.schemaVersion.name: db.schemaVersion,

      ExtraBackupData.createdAt.name: currentTime.toIso8601String(),

      for (final value in BackupTable.values)
        value.name: (await db.select(value.getTable(db)).get())
            .map((v) => v.toJson())
            .toList(),
    };
  }

  Future<void> exportBackup() async {
    final now = DateTime.now();

    final backup = await buildBackup(now);

    final json = const JsonEncoder.withIndent('  ').convert(backup);

    final fileName =
        'studyhall_backup_${formatDateAsDDMMMYYYYHHMMa(now).replaceAll(RegExp(r'[^a-zA-Z0-9]+'), '-')}.json';

    await exportBackupFile(json: json, fileName: fileName);
  }

  static void validateBackup(dynamic backup) {
    if (backup is! Map<String, dynamic>) {
      throw Exception('Backup root must be a JSON object');
    }

    final expectedKeys = {
      ExtraBackupData.schemaVersion.name,
      ExtraBackupData.createdAt.name,
      ...BackupTable.values.map((e) => e.name),
    };

    final actualKeys = backup.keys.toSet();

    if (actualKeys.length != expectedKeys.length ||
        !actualKeys.containsAll(expectedKeys)) {
      throw Exception('Backup structure does not match expected schema');
    }

    if (backup[ExtraBackupData.schemaVersion.name] is! int) {
      throw Exception('Invalid schemaVersion');
    }

    if (backup[ExtraBackupData.createdAt.name] is! String) {
      throw Exception('Invalid createdAt');
    }

    for (final table in BackupTable.values) {
      final data = backup[table.name];

      if (data is! List) {
        throw Exception('${table.name} must be a List');
      }

      if (data.isNotEmpty && data.first is! Map) {
        throw Exception('${table.name} rows must be JSON objects');
      }
    }
  }

  Future<void> importBackup(Map<String, dynamic> backup) async {
    final backupSchemaVersion = backup[ExtraBackupData.schemaVersion.name];

    if (backupSchemaVersion != db.schemaVersion) {
      throw Exception(
        'Backup schema version '
        '$backupSchemaVersion does not match '
        'current schema version ${db.schemaVersion}',
      );
    }

    for (final table in BackupTable.values) {
      if (!backup.containsKey(table.name)) {
        throw Exception('Missing table: ${table.name}');
      }
    }

    await db.transaction(() async {
      await db.batch((batch) {
        // order is reversed to delete the dependent tables first
        for (final value in BackupTable.values.reversed) {
          batch.deleteAll(value.getTable(db));
        }
      });

      await db.batch((batch) {
        for (final value in BackupTable.values) {
          batch.insertAll(
            value.getTable(db),
            (backup[value.name] as List).map((row) => value.fromJson(row)),
          );
        }
      });
    });
  }
}
