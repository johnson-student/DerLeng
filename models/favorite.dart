class Favorite {
  final String favoriteId;
  final String placeId;

  const Favorite({required this.favoriteId, required this.placeId});

  @override
  String toString() => 'Favorite($favoriteId, place: $placeId)';
}
