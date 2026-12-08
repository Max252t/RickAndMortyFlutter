import 'dart:js_interop';

import 'package:web/web.dart' as web;

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final blob = web.Blob(
      [contents.toJS].toJS,
      web.BlobPropertyBag(type: 'application/json;charset=utf-8'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = 'favorites.json';
    anchor.click();
    Future<void>.delayed(
      const Duration(seconds: 1),
      () => web.URL.revokeObjectURL(url),
    );
    return const ExportDownloaded();
  } catch (_) {
    return const ExportFailed();
  }
}
