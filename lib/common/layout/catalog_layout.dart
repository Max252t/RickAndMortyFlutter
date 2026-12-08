import 'package:flutter/material.dart';

import '../../features/character/presentation/view/character_list_screen.dart';
import '../../l10n/app_localizations.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../features/character/presentation/bloc/list/character_list_bloc.dart';
import '../../features/character/presentation/bloc/list/character_list_state.dart';
import '../../features/character/presentation/view/character_detail_screen.dart';

class CatalogLayout extends StatelessWidget {
  const CatalogLayout({super.key, required this.child});
  final Widget child;
  static bool isWide(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= 840;
  @override
  Widget build(BuildContext context) {
    final wide = isWide(context);
    return Row(
      children: [
        if (wide) ...[
          SizedBox(
            width: (MediaQuery.sizeOf(context).width * 0.29).clamp(
              310.0,
              420.0,
            ),
            child: const CharacterListScreen(),
          ),
          const VerticalDivider(width: 1),
        ],
        Expanded(key: const ValueKey('route'), child: child),
      ],
    );
  }
}

class CatalogHome extends StatelessWidget {
  const CatalogHome({super.key});
  @override
  Widget build(BuildContext context) => !CatalogLayout.isWide(context)
      ? const CharacterListScreen()
      : BlocBuilder<CharacterListBloc, CharacterListState>(
          builder: (context, state) {
            if (state is CharacterListLoaded && state.items.isNotEmpty) {
              final id = state.items.first.id;
              return CharacterDetailScreen(key: ValueKey(id), id: id);
            }
            return Scaffold(
              body: Center(
                child: Text(AppLocalizations.of(context).selectCharacter),
              ),
            );
          },
        );
}
