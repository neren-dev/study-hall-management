import 'dart:io';
import 'dart:typed_data';

import 'package:file_selector/file_selector.dart';
import 'package:flutter_file_dialog/flutter_file_dialog.dart';

Future<void> exportBackupFile({
  required String json,
  required String fileName,
}) async {
  final bytes = Uint8List.fromList(json.codeUnits);

  if (Platform.isAndroid) {
    await FlutterFileDialog.saveFile(
      params: SaveFileDialogParams(data: bytes, fileName: fileName),
    );

    return;
  }

  final location = await getSaveLocation(suggestedName: fileName);

  if (location == null) return;

  final file = XFile.fromData(
    bytes,
    mimeType: 'application/json',
    name: fileName,
  );

  await file.saveTo(location.path);
}
