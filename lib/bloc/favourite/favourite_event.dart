part of 'favourite_bloc.dart';

abstract class FavoriteEvent extends Equatable {}

class LoadFavorites extends FavoriteEvent {
  @override
  List<Object?> get props => [];
}

class ToggleFavorite extends FavoriteEvent {
  final Results character;
  ToggleFavorite(this.character);

  @override
  List<Object?> get props => [character];
}
