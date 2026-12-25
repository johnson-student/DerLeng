import '../models/favorite.dart';
import '../models/tourist_place.dart';
import './app_exceptions.dart';
import 'place_service.dart';

class FavoriteService {
  final PlaceService _placeService;
  final List<Favorite> _favorites = [];
  int _nextId = 1;

  FavoriteService(this._placeService);

  Favorite addFavorite(String placeId) {
    final place = _placeService.getPlaceById(placeId);
    if (_favorites.any((favorite) => favorite.placeId == placeId)) {
      throw DuplicateException('"${place.name}" is already in your favorites.');
    }

    final favorite = Favorite(favoriteId: 'fav_${_nextId++}', placeId: placeId);
    _favorites.add(favorite);
    return favorite;
  }

  void removeFavorite(String placeId) {
    final count = _favorites.length;
    _favorites.removeWhere((favorite) => favorite.placeId == placeId);
    if (_favorites.length == count) {
      throw const NotFoundException('This place is not in your favorites.');
    }
  }

  List<TouristPlace> getFavorites() =>
      _favorites.map((f) => _placeService.getPlaceById(f.placeId)).toList();

  bool isFavorite(String placeId) =>
      _favorites.any((favorite) => favorite.placeId == placeId);
}
