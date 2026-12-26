import 'package:derleng_flutter/models/trip.dart';
import 'package:flutter/material.dart';

import 'form/trip_form.dart';

class TripDetailScreen extends StatelessWidget {
  final Trip trip;

  const TripDetailScreen({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    final dates = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(trip.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit trip',
            onPressed: () {
              Navigator.push<Trip>(
                context,
                MaterialPageRoute(
                  builder: (context) => TripFormScreen(trip: trip),
                ),
              );
            },
          ),
        ],
      ),
      body: ListView(
        children: [
          ListTile(
            title: const Text('Destination'),
            subtitle: Text(trip.destination),
          ),
          ListTile(
            title: const Text('Start date'),
            subtitle: Text(dates.formatMediumDate(trip.startDate)),
          ),
          ListTile(
            title: const Text('End date'),
            subtitle: Text(dates.formatMediumDate(trip.endDate)),
          ),
        ],
      ),
    );
  }
}
