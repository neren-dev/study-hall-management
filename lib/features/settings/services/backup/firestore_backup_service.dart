import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:study_hall_management/data/db/app_database.dart';
import 'package:study_hall_management/features/settings/services/backup/backup_table_enum.dart';

class FirestoreBackupService {
  final AppDatabase db;
  final FirebaseFirestore firestore;
  final String uid;

  const FirestoreBackupService({
    required this.db,
    required this.firestore,
    required this.uid,
  });

  DocumentReference<Map<String, dynamic>> get _backupMeta => firestore
      .collection('users')
      .doc(uid)
      .collection('metadata')
      .doc('backup');

  CollectionReference<Map<String, dynamic>> _collection(BackupTable table) {
    return firestore.collection('users').doc(uid).collection(table.name);
  }

  Future<void> uploadBackup() async {
    await _backupMeta.set({
      ExtraBackupData.schemaVersion.name: db.schemaVersion,
      ExtraBackupData.createdAt.name: FieldValue.serverTimestamp(),
    });

    for (final table in BackupTable.values) {
      final collection = _collection(table);

      // remove previous backup
      final existing = await collection.get();

      if (existing.docs.isNotEmpty) {
        WriteBatch batch = firestore.batch();

        /// necessary as firestore limits batch operation to 500
        var writes = 0;

        for (final doc in existing.docs) {
          batch.delete(doc.reference);

          if (++writes == 450) {
            await batch.commit();
            batch = firestore.batch();
            writes = 0;
          }
        }

        if (writes > 0) {
          await batch.commit();
        }
      }

      final rows = switch (table) {
        BackupTable.visitLogs => await db.visitLogsDao.getLast100DaysLogs(),
        BackupTable.planPurchases =>
          await db.planPurchasesDao.getLast100DaysPurchases(),

        _ => await db.select(table.getTable(db)).get(),
      };
      // db.select(table.getTable(db)).get();

      WriteBatch batch = firestore.batch();
      var writes = 0;

      for (final row in rows) {
        final json = row.toJson();

        final docId = table.firestoreDocId(json);

        batch.set(
          docId == null ? collection.doc() : collection.doc(docId),
          json,
        );

        if (++writes == 450) {
          await batch.commit();
          batch = firestore.batch();
          writes = 0;
        }
      }

      if (writes > 0) {
        await batch.commit();
      }
    }
  }

  Future<void> restoreBackup() async {
    final metadata = await _backupMeta.get();

    if (!metadata.exists) {
      throw Exception('No backup found.');
    }

    final schemaVersion = metadata.data()![ExtraBackupData.schemaVersion.name];

    if (schemaVersion != db.schemaVersion) {
      throw Exception(
        'Backup schema version $schemaVersion '
        'does not match current schema ${db.schemaVersion}',
      );
    }

    await db.transaction(() async {
      await db.batch((batch) {
        for (final table in BackupTable.values.reversed) {
          batch.deleteAll(table.getTable(db));
        }
      });

      for (final table in BackupTable.values) {
        final snapshot = await _collection(table).get();

        await db.batch((batch) {
          batch.insertAll(
            table.getTable(db),
            snapshot.docs.map((doc) => table.fromJson(doc.data())),
          );
        });
      }
    });
  }
}
