import 'package:derleng_flutter/models/tourist_place.dart';
import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/services/trip_planning_service.dart';
import 'package:derleng_flutter/utils/trip_dates.dart';
import 'package:derleng_flutter/widgets/shared/landscape.dart';
import 'package:flutter/material.dart';

import 'place_detail_screen.dart';
import 'explore_screen.dart';
import '../widgets/shared/primary_action_button.dart';
import 'trip_form_screen.dart';

class TripDetailScreen extends StatefulWidget {
  final Trip trip;
  final TripPlanningService planner;

  const TripDetailScreen({
    super.key,
    required this.trip,
    required this.planner,
  });

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  Future<void> addAttraction() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (context) =>
            ExploreScreen(widget.planner, target: widget.trip),
      ),
    );
    if (mounted) setState(() {});
  }

  Future<void> editTrip() async {
    final updatedTrip = await Navigator.push<Trip>(
      context,
      MaterialPageRoute(
        builder: (context) => TripFormScreen(
          trip: widget.trip,
          tripService: widget.planner.trips,
        ),
      ),
    );

    if (updatedTrip == null || !mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final places = widget.planner.getTripPlaces(widget.trip.tripId);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trip.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit trip',
            onPressed: editTrip,
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Destination'),
            subtitle: Text(widget.trip.destination),
          ),
          ListTile(
            title: const Text('Start date'),
            subtitle: Text(formatTripDate(context, widget.trip.startDate)),
          ),
          ListTile(
            title: const Text('End date'),
            subtitle: Text(formatTripDate(context, widget.trip.endDate)),
          ),
          const Divider(),
          const ListTile(title: Text('Attractions')),
          if (places.isEmpty)
            const ListTile(title: Text('No attractions added yet')),
          for (final place in places)
            TripAttractionTile(
              place: place,
              onTap: () {
                Navigator.push<bool>(
                  context,
                  MaterialPageRoute(
                    builder: (context) => PlaceDetailScreen(
                      place,
                      widget.planner,
                      target: widget.trip,
                    ),
                  ),
                );
              },
              onRemove: () {
                setState(() {
                  widget.planner.removePlaceFromTrip(
                    widget.trip.tripId,
                    place.placeId,
                  );
                });
              },
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: PrimaryActionButton(
              icon: Icons.add,
              label: 'Add attraction',
              onPressed: addAttraction,
            ),
          ),
        ],
      ),
    );
  }
}

class TripAttractionTile extends StatelessWidget {
  const TripAttractionTile({
    super.key,
    required this.place,
    required this.onTap,
    required this.onRemove,
  });

  final TouristPlace place;
  final VoidCallback onTap;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          Positioned.fill(child: Landscape(place)),
          const Positioned.fill(child: ColoredBox(color: Color(0x99000000))),
          Material(
            type: MaterialType.transparency,
            child: ListTile(
              minTileHeight: 112,
              textColor: Colors.white,
              iconColor: Colors.white,
              title: Text(place.name),
              onTap: onTap,
              trailing: IconButton(
                icon: const Icon(Icons.remove_circle_outline),
                tooltip: 'Remove ${place.name} from trip',
                onPressed: onRemove,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
