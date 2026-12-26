import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/screens/form/trip_form.dart';
import 'package:derleng_flutter/screens/trip_detail_screen.dart';
import 'package:derleng_flutter/services/trip_service.dart';
import 'package:flutter/material.dart';

class MyTripsScreen extends StatefulWidget {
  const MyTripsScreen({super.key});

  @override
  State<MyTripsScreen> createState() => _MyTripsScreenState();
}

class _MyTripsScreenState extends State<MyTripsScreen> {
  final TripService tripService = TripService();

  void onPressed() async {

    final Trip? newTrip = await Navigator.push<Trip>(
      context,
      MaterialPageRoute(builder: (context) => TripFormScreen.create(tripId: tripService,)),
    );
    if (newTrip == null) return;
    tripService.createTrip(newTrip);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final trips = tripService.getAllTrips();

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Expanded(
            child: trips.isEmpty
                ? const Center(child: Text('No trips yet'))
                : ListView.builder(
                    itemCount: trips.length,
                    itemBuilder: (context, index) {
                      final trip = trips[index];

                      return Dismissible(
                        key: ObjectKey(trip),
                        direction: DismissDirection.startToEnd,
                        onDismissed: (_) {
                          setState(() {
                            tripService.deleteTrip(trip);
                          });
                        },
                        child: TripTile(
                          trip: trip,
                          onTap: () async {
                            await Navigator.push<void>(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TripDetailScreen(trip: trip),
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
              onPressed: onPressed,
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
    return ListTile(
      title: Text(trip.title),
      subtitle: Text(trip.destination),
      tileColor: const Color.fromARGB(255, 225, 223, 223),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => TripDetailScreen(trip: trip)),
        );
      },
    );
  }
}
