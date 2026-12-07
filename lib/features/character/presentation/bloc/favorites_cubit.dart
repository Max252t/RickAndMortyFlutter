import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../common/platform/export_result.dart';
import '../../domain/i_favorites_repository.dart';
import '../../domain/character_model.dart';

class FavoritesCubit extends Cubit<List<CharacterModel>?> {
  FavoritesCubit(this._repo) : super(null) {
    _pending = _load();
  }
  final IFavoritesRepository _repo;
  late Future<void> _pending;
  Future<void> _load() async {
    emit(await _repo.load());
  }

  Future<void> toggle(CharacterModel character) {
    final update = _pending.then((_) async {
      final current = state!;
      final next = current.any((item) => item.id == character.id)
          ? current.where((item) => item.id != character.id).toList()
          : [...current, character];
      await _repo.save(next);
      emit(next);
    });
    _pending = update.catchError((Object _) {});
    return update;
  }

  Future<ExportResult> export() => _repo.export(state!);
}
