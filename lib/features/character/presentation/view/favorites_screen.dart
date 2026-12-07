import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/platform/export_result.dart';
import '../../../../common/widgets/app_scaffold.dart';
import '../../../../l10n/app_localizations.dart';
import '../bloc/favorites_cubit.dart';
import 'widgets/character_card.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final items = context.watch<FavoritesCubit>().state;
    final l10n = AppLocalizations.of(context);
    return AppScaffold(
      title: l10n.favorites,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.download),
              label: Text(l10n.exportFavorites),
              onPressed: items == null
                  ? null
                  : () async {
                      final result = await context
                          .read<FavoritesCubit>()
                          .export();
                      if (!context.mounted) return;
                      final message = switch (result) {
                        ExportSaved(:final path) => '${l10n.savedFile} $path',
                        ExportDownloaded() => l10n.downloadedFile,
                        ExportFailed() => l10n.exportFailed,
                        ExportUnsupported() => l10n.exportUnsupported,
                      };
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: SelectableText(message)),
                      );
                    },
            ),
          ),
          Expanded(
            child: items == null
                ? const Center(child: CircularProgressIndicator())
                : items.isEmpty
                ? Center(child: Text(l10n.emptyFavorites))
                : ListView.separated(
                    padding: const EdgeInsets.all(16),
                    itemCount: items.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 8),
                    itemBuilder: (_, i) =>
                        CharacterCard(character: items[i], showFavorite: true),
                  ),
          ),
        ],
      ),
    );
  }
}
