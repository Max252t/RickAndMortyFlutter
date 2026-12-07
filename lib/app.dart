import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:rickandmortyflutter/common/locale/locale_bloc.dart';
import 'package:rickandmortyflutter/common/navigation/app_router.dart';
import 'package:rickandmortyflutter/common/network/dio_client.dart';
import 'package:rickandmortyflutter/common/theme/app_theme.dart';
import 'package:rickandmortyflutter/common/theme/theme_bloc.dart';
import 'package:rickandmortyflutter/features/character/data/api/character_api.dart';
import 'package:rickandmortyflutter/features/character/data/character_repository.dart';
import 'package:rickandmortyflutter/features/character/data/data_sources/network_character_data_source.dart';
import 'package:rickandmortyflutter/features/character/domain/i_character_repository.dart';
import 'package:rickandmortyflutter/features/character/presentation/bloc/list/character_list_bloc.dart';
import 'package:rickandmortyflutter/features/character/presentation/bloc/list/character_list_event.dart';
import 'package:rickandmortyflutter/l10n/app_localizations.dart';

import 'package:rickandmortyflutter/common/settings/settings_storage.dart';

import 'features/character/data/data_sources/local_character_data_source.dart';
import 'features/character/data/favorites_repository.dart';
import 'features/character/domain/i_favorites_repository.dart';
import 'features/character/presentation/bloc/favorites_cubit.dart';

class App extends StatelessWidget {
  const App({super.key, required this.settings});
  final SettingsStorage settings;

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider<ILocalCharacterDataSource>(
          create: (_) => LocalCharacterDataSource(),
        ),
        RepositoryProvider<IFavoritesRepository>(
          create: (context) =>
              FavoritesRepository(context.read<ILocalCharacterDataSource>()),
        ),
        RepositoryProvider<ICharacterRepository>(
          create: (context) => CharacterRepository(
            NetworkCharacterDataSource(CharacterApi(DioClient.create())),
            context.read<ILocalCharacterDataSource>(),
          ),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                CharacterListBloc(context.read<ICharacterRepository>())
                  ..add(const CharacterListStarted()),
          ),
          BlocProvider(
            create: (context) =>
                FavoritesCubit(context.read<IFavoritesRepository>()),
          ),
          BlocProvider(create: (_) => ThemeBloc(settings)),
          BlocProvider(
            create: (_) => LocaleBloc(
              settings,
              AppLocalizations.supportedLocales,
              system: WidgetsBinding.instance.platformDispatcher.locale,
            ),
          ),
        ],
        child: Builder(
          builder: (context) => MaterialApp.router(
            routerConfig: AppRouter.router,
            onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: context.watch<ThemeBloc>().state,
            locale: context.watch<LocaleBloc>().state,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    );
  }
}
