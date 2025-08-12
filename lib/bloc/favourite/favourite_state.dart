part of 'favourite_bloc.dart';

abstract class FavoriteState extends Equatable {}

class FavoriteInitial extends FavoriteState {
  @override
  List<Object?> get props => [];
}

class FavoriteLoaded extends FavoriteState {
  final List<Results> favorites;
  FavoriteLoaded(this.favorites);

  @override
  List<Object?> get props => [favorites];
}
