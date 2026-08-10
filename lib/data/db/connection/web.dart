import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:study_hall_management/features/shared/logic/utils/dev/logger.dart';

LazyDatabase createConnection() {
  return LazyDatabase(() async {
    final result = await WasmDatabase.open(
      databaseName: 'studyhall.db',
      sqlite3Uri: Uri.parse('sqlite3.wasm'),
      driftWorkerUri: Uri.parse('drift_worker.js'),
    );
    final logger = Logger(name: 'db/connection/web.dart');
    if (result.chosenImplementation == WasmStorageImplementation.inMemory) {
      logger.log('⚠️ WARNING: No persistence available!');
    }
    logger.log('Drift using ${result.chosenImplementation}');
    return result.resolvedExecutor;
  });
}
