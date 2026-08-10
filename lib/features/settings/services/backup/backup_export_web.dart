import 'dart:convert';
import 'dart:html' as html;

Future<void> exportBackupFile({
  required String json,
  required String fileName,
}) async {
  final blob = html.Blob([utf8.encode(json)], 'application/json');

  final url = html.Url.createObjectUrlFromBlob(blob);

  html.AnchorElement(href: url)
    ..download = fileName
    ..click();

  html.Url.revokeObjectUrl(url);
}
