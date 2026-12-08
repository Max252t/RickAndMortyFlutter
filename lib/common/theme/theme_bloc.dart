import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmortyflutter/common/theme/theme_event.dart';

import 'package:rickandmortyflutter/common/settings/settings_storage.dart';

class ThemeBloc extends Bloc<ThemeEvent, ThemeMode> {
  ThemeBloc(SettingsStorage settings) : super(settings.theme) {
    on<ThemeToggled>((event, emit) async {
      final mode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      emit(mode);
      await settings.saveTheme(mode);
    });
  }
}
