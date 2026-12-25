import '../models/trip.dart';
import 'app_exceptions.dart';

/// Creates, edits, deletes, and lists trips.
class TripService {
  final List<Trip> _trips = [];
  int _nextId = 1;

  /// A trip needs a title, destination, and a valid date range
  Trip createTrip({
    required String title,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    _validate(title, destination, startDate, endDate);
    final trip = Trip(
      tripId: 'trip_${_nextId++}',
      title: title.trim(),
      destination: destination.trim(),
      startDate: startDate,
      endDate: endDate,
    );
    _trips.add(trip);
    return trip;
  }

  Trip editTrip(
    String tripId, {
    required String title,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
  }) {
    final trip = getTripById(tripId);
    // Validate first so an invalid edit doesn't change the trip
    _validate(title, destination, startDate, endDate);
    trip.updateDetails(
      title: title.trim(),
      destination: destination.trim(),
      startDate: startDate,
      endDate: endDate,
    );
    return trip;
  }

  void deleteTrip(String tripId) {
    final count = _trips.length;
    _trips.removeWhere((trip) => trip.tripId == tripId);
    if (_trips.length == count) {
      throw NotFoundException('Trip not found: $tripId');
    }
  }

  List<Trip> getAllTrips() => List.unmodifiable(_trips);

  Trip getTripById(String tripId) {
    final trip = _trips.where((item) => item.tripId == tripId).firstOrNull;
    if (trip == null) throw NotFoundException('Trip not found: $tripId');
    return trip;
  }

  void _validate(
    String title,
    String destination,
    DateTime startDate,
    DateTime endDate,
  ) {
    if (title.trim().isEmpty) {
      throw const ValidationException('Trip title cannot be empty.');
    }
    if (destination.trim().isEmpty) {
      throw const ValidationException('Trip destination cannot be empty.');
    }
    if (endDate.isBefore(startDate)) {
      throw const ValidationException(
        'End date cannot be earlier than the start date.',
      );
    }
  }
}
