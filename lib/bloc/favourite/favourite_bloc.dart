import 'dart:async';
import 'package:character_rick_and_morty/data/models/character.dart';
import 'package:character_rick_and_morty/data/repositories/cached_repo.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'favourite_event.dart';
part 'favourite_state.dart';

class FavoriteBloc extends Bloc<FavoriteEvent, FavoriteState> {
  static const _key = 'favorite_characters';
  final CachedRepo cachedRepo;
  FavoriteBloc({required this.cachedRepo}) : super(FavoriteInitial()) {
    on<LoadFavorites>(_onLoadFavorites);
    on<ToggleFavorite>(_onToggleFavorite);
  }

  Future<void> _onLoadFavorites(
      LoadFavorites event, Emitter<FavoriteState> emit) async {
    final List<Results> favorites = await cachedRepo.onLoadData(_key);
    emit(FavoriteLoaded(cachedRepo.sortDataByName(favorites)));
  }

  Future<void> _onToggleFavorite(
      ToggleFavorite event, Emitter<FavoriteState> emit) async {
    final List<Results> saved =
        await cachedRepo.onSaveData(_key, event.character);
    emit(FavoriteLoaded(saved));
  }
}
