import 'package:flutter/material.dart';
import 'package:rickandmortyflutter/app.dart';

import 'package:rickandmortyflutter/common/settings/settings_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStorage.open();
  runApp(App(settings: settings));
}
