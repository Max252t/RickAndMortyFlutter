import 'package:flutter/material.dart';
import 'package:rickandmortyflutter/common/widgets/language_toggle_button.dart';
import 'package:rickandmortyflutter/common/widgets/theme_toggle_button.dart';
import 'package:rickandmortyflutter/l10n/app_localizations.dart';

import 'package:go_router/go_router.dart';

import '../navigation/app_router.dart';

class AppScaffold extends StatelessWidget {
  const AppScaffold({
    super.key,
    required this.body,
    this.title,
    this.showFavorites = false,
    this.showSettings = true,
  });

  final Widget body;
  final String? title;
  final bool showFavorites;
  final bool showSettings;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title ?? AppLocalizations.of(context).appTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        actions: [
          if (showFavorites)
            IconButton(
              tooltip: AppLocalizations.of(context).favorites,
              icon: const Icon(Icons.star_outline),
              onPressed: () => context.go(AppRoutes.favorites),
            ),
          if (showSettings) ...[
            const LanguageToggleButton(),
            const ThemeToggleButton(),
          ],
        ],
      ),
      body: body,
    );
  }
}
