import 'tourist_place.dart';

/// A trip references tourist places that can also appear in other trips.
class Trip {
  /// Fields 
  final String tripId;
  String _title;
  String _destination;
  DateTime _startDate;
  DateTime _endDate;
  final List<TouristPlace> _places = [];
  
  /// Constructor
  Trip({
    required this.tripId,
    required String title,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
  }) : _title = title,
       _destination = destination,
       _startDate = startDate,
       _endDate = endDate;

  /// Getters
  String get title => _title;
  String get destination => _destination;
  DateTime get startDate => _startDate;
  DateTime get endDate => _endDate;

  /// A read-only view so outside code cannot change the list directly
  List<TouristPlace> get places => List.unmodifiable(_places);


  /// Methods
  bool containsPlace(String placeId) =>
      _places.any((place) => place.placeId == placeId);

  void addPlace(TouristPlace place) {
    _places.add(place);
  }

  /// Returns true if something was removed
  bool removePlace(String placeId) {
    final before = _places.length;
    _places.removeWhere((place) => place.placeId == placeId);
    return _places.length < before;
  }

  /// Validates data before this is called
  void updateDetails({
    required String title,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    _title = title;
    _destination = destination;
    _startDate = startDate;
    _endDate = endDate;
  }

  @override
  String toString() => 'Trip($tripId, $_title, $_destination)';
}
