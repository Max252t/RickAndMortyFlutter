import 'dart:ui';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmortyflutter/common/locale/locale_event.dart';

import 'package:rickandmortyflutter/common/settings/settings_storage.dart';

class LocaleBloc extends Bloc<LocaleEvent, Locale> {
  final SettingsStorage settings;
  LocaleBloc(this.settings, this._supported, {required Locale system})
    : super(
        _supported.firstWhere(
          (locale) =>
              locale.languageCode == (settings.language ?? system.languageCode),
          orElse: () => _supported.first,
        ),
      ) {
    on<LocaleToggled>(_onToggled);
  }

  final List<Locale> _supported;

  Future<void> _onToggled(LocaleToggled event, Emitter<Locale> emit) async {
    final index = _supported.indexWhere(
      (locale) => locale.languageCode == state.languageCode,
    );
    emit(_supported[(index + 1) % _supported.length]);
    await settings.saveLanguage(state);
  }
}
