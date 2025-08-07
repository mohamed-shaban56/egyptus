class FavoriteState {}

class FavoriteStateSuccess extends FavoriteState {
  final List<dynamic> favoritList;

  FavoriteStateSuccess({required this.favoritList});
}

class FavoriteStateIntial extends FavoriteState {}
