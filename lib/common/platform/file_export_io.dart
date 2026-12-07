import 'dart:io';

import 'package:path_provider/path_provider.dart';

import 'export_result.dart';

Future<ExportResult> exportFile(String contents) async {
  try {
    final dir =
        await getDownloadsDirectory() ??
        await getApplicationDocumentsDirectory();
    await dir.create(recursive: true);
    final file = File.fromUri(
      dir.uri.resolve(
        'favorites-${DateTime.now().microsecondsSinceEpoch}.json',
      ),
    );
    await file.writeAsString(contents, flush: true);
    return ExportSaved(file.path);
  } on UnsupportedError {
    return const ExportUnsupported();
  } catch (_) {
    return const ExportFailed();
  }
}
