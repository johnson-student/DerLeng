import 'package:derleng_flutter/models/trip.dart';
import 'package:flutter/material.dart';

import 'form/trip_form.dart';

class TripDetailScreen extends StatefulWidget {
  final Trip trip;
  const TripDetailScreen({super.key, required this.trip});

  @override
  State<TripDetailScreen> createState() => _TripDetailScreenState();
}

class _TripDetailScreenState extends State<TripDetailScreen> {
  void onPress() async {
    final updatedTrip = await Navigator.push<Trip>(
      context,
      MaterialPageRoute(
        builder: (context) => TripFormScreen.edit(existingTrip: widget.trip,),
      ),
    );

    if (updatedTrip == null || !mounted) return;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final dates = MaterialLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trip.title),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            tooltip: 'Edit trip',
            onPressed: onPress,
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
            subtitle: Text(dates.formatMediumDate(widget.trip.startDate)),
          ),
          ListTile(
            title: const Text('End date'),
            subtitle: Text(dates.formatMediumDate(widget.trip.endDate)),
          ),
        ],
      ),
    );
  }
}
