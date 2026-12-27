import '../models/tourist_place.dart';
import 'app_exceptions.dart';
import 'place_service.dart';
import 'trip_service.dart';

/// Keeps trip and place data in sync.
class TripPlanningService {
  final TripService trips;
  final PlaceService places;

  TripPlanningService(this.trips, this.places);

  /// A place must exist and can only be added once to the same trip.
  TouristPlace addPlaceToTrip(int tripId, String placeId) {
    final trip = trips.getTripById(tripId);
    final place = places.getPlaceById(placeId);
    if (trip.containsPlace(placeId)) {
      throw DuplicateException(
        '"${place.name}" is already in the trip "${trip.title}".',
      );
    }
    trip.addPlace(place);
    return place;
  }

  void removePlaceFromTrip(int tripId, String placeId) {
    final trip = trips.getTripById(tripId);
    if (!trip.removePlace(placeId)) {
      throw const NotFoundException('This place is not in the trip.');
    }
  }

  /// Returns the place details for every stop in a trip.
  List<TouristPlace> getTripPlaces(int tripId) {
    final trip = trips.getTripById(tripId);
    return trip.places;
  }
}
