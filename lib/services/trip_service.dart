import 'package:flutter/scheduler.dart';

import '../models/trip.dart';
import 'app_exceptions.dart';

/// Creates, edits, deletes, and lists trips.
class TripService {
  final List<Trip> _trips = [];
  int _nextId = 1;

  int nextTripId() {
    return _nextId++;
  }

  /// A trip needs a title, destination, and a valid date range
  void createTrip(Trip? newTrip) {
    if (newTrip == null) return;
    _trips.add(newTrip);
    return;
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

  void deleteTrip(Trip trip) {
    Trip? tripId = _trips.where((t) => t.tripId == trip.tripId).firstOrNull;
    if (tripId == null) {
      throw Exception("no ID found");
    }
    _trips.removeWhere((t) => t.tripId == trip.tripId);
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
