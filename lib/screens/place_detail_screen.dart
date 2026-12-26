import 'package:flutter/material.dart';

import '../models/tourist_place.dart';
import '../models/trip.dart';
import '../services/trip_service.dart';
import '../widgets/shared/landscape.dart';
import '../widgets/shared/primary_action_button.dart';

class PlaceDetailScreen extends StatelessWidget {
  final TouristPlace place;
  final TripService tripService;
  final Trip? target;
  const PlaceDetailScreen(
    this.place,
    this.tripService, {
    super.key,
    this.target,
  });

  Widget buildTripSheet(BuildContext context) {
    final trips = tripService.getAllTrips();
    return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            'Add ${place.name} to',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          if (trips.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 16),
              child: Text('No trips available.'),
            ),
          for (final trip in trips)
            ListTile(
              title: Text(trip.title),
              subtitle: Text(
                trip.containsPlace(place.placeId)
                    ? 'Already added'
                    : trip.destination,
              ),
              enabled: !trip.containsPlace(place.placeId),
              onTap: () => Navigator.pop(context, trip),
            ),
        ],
      ),
    );
  }

  Future<void> addPlace(BuildContext context) async {
    final trip =
        target ??
        await showModalBottomSheet<Trip>(
          context: context,
          showDragHandle: true,
          builder: buildTripSheet,
        );
    if (trip == null || !context.mounted) return;
    if (trip.containsPlace(place.placeId)) return;
    trip.addPlace(place);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${place.name} added to ${trip.title}')),
    );
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final included = target?.containsPlace(place.placeId) ?? false;
    return Scaffold(
      appBar: AppBar(title: const Text('Place details')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: AspectRatio(
                  aspectRatio: 2,
                  child: Landscape(place, gallery: true),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                place.name,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 16),
              Text(
                '${place.province}  ·  ${place.category}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.primary,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                place.description,
                style: const TextStyle(fontSize: 17, height: 1.6),
              ),
              const SizedBox(height: 24),
              PrimaryActionButton(
                icon: included ? Icons.check : Icons.add,
                label: included ? 'Already in this trip' : 'Add to trip',
                onPressed: included ? null : () => addPlace(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
