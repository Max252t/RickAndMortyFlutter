import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../l10n/app_localizations.dart';
import '../../../domain/character_model.dart';
import '../../bloc/favorites_cubit.dart';

class FavoriteButton extends StatelessWidget {
  const FavoriteButton({super.key, required this.character});
  final CharacterModel character;
  @override
  Widget build(BuildContext context) {
    final items = context.watch<FavoritesCubit>().state;
    final selected = items?.any((item) => item.id == character.id) ?? false;
    final l10n = AppLocalizations.of(context);
    return IconButton(
      isSelected: selected,
      icon: const Icon(Icons.star_border),
      selectedIcon: Icon(
        Icons.star,
        color: Theme.of(context).colorScheme.primary,
      ),
      tooltip: selected ? l10n.removeFavorite : l10n.addFavorite,
      onPressed: items == null
          ? null
          : () async {
              try {
                await context.read<FavoritesCubit>().toggle(character);
              } catch (_) {
                if (context.mounted) {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(SnackBar(content: Text(l10n.favoriteFailed)));
                }
              }
            },
    );
  }
}
