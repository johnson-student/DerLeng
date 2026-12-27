import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/screens/trip_form_screen.dart';
import 'package:derleng_flutter/screens/trip_detail_screen.dart';
import 'package:derleng_flutter/services/trip_planning_service.dart';
import 'package:derleng_flutter/utils/trip_dates.dart';
import 'package:derleng_flutter/widgets/shared/empty_state_view.dart';
import 'package:flutter/material.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key, required this.planner});

  final TripPlanningService planner;

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  Future<void> createTrip() async {
    final trip = await Navigator.push<Trip>(
      context,
      MaterialPageRoute(
        builder: (context) => TripFormScreen(tripService: widget.planner.trips),
      ),
    );
    if (trip != null && mounted) setState(() {});
  }

  Future<bool?> confirmDelete(Trip trip) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete trip?'),
        content: Text('Remove ${trip.title} and all its attractions?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final trips = widget.planner.trips.getAllTrips();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        spacing: 20,
        children: [
          Expanded(
            child: trips.isEmpty
                ? const Center(
                    child: EmptyStateView(
                      icon: Icons.luggage_outlined,
                      title: 'No trips yet',
                    ),
                  )
                : ListView.separated(
                    itemCount: trips.length,
                    separatorBuilder: (context, index) =>
                        const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final trip = trips[index];

                      return Dismissible(
                        key: ObjectKey(trip),
                        direction: DismissDirection.startToEnd,
                        confirmDismiss: (_) => confirmDelete(trip),
                        onDismissed: (_) {
                          setState(() {
                            widget.planner.trips.deleteTrip(trip.tripId);
                          });
                        },
                        child: TripTile(
                          trip: trip,
                          onTap: () async {
                            await Navigator.push<void>(
                              context,
                              MaterialPageRoute(
                                builder: (context) => TripDetailScreen(
                                  trip: trip,
                                  planner: widget.planner,
                                ),
                              ),
                            );

                            if (!mounted) return;
                            setState(() {});
                          },
                        ),
                      );
                    },
                  ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: IconButton(
              onPressed: createTrip,
              icon: const Icon(Icons.add),
              color: const Color.fromARGB(255, 30, 29, 29),
              tooltip: 'Create trip',
            ),
          ),
        ],
      ),
    );
  }
}

class TripTile extends StatelessWidget {
  final Trip trip;
  final VoidCallback onTap;

  const TripTile({super.key, required this.trip, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final dates = DateTimeRange(start: trip.startDate, end: trip.endDate);

    return ListTile(
      title: Text(trip.title),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(trip.destination),
          Text(formatTripDateRange(context, dates)),
        ],
      ),
      isThreeLine: true,
      tileColor: const Color.fromARGB(255, 225, 223, 223),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      onTap: onTap,
    );
  }
}
