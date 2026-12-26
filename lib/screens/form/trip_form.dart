import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/services/trip_service.dart';
import 'package:flutter/material.dart';

class TripFormScreen extends StatefulWidget {
  final Trip? trip;
  final TripService? tripService;

  const TripFormScreen.create({super.key, required TripService tripId})
    : trip = null,
      tripService = tripId;

  const TripFormScreen.edit({super.key, required Trip existingTrip})
    : trip = existingTrip,
      tripService = null;

  @override
  State<TripFormScreen> createState() => _TripFormScreenState();
}

class _TripFormScreenState extends State<TripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final destinationController = TextEditingController();
  DateTimeRange? tripDates;
  final tripDatesController = TextEditingController();


  @override
  void initState() {
    super.initState();

    final Trip? trip = widget.trip;
    if (trip == null) return;

    nameController.text = trip.title;
    destinationController.text = trip.destination;
    tripDates = DateTimeRange(start: trip.startDate, end: trip.endDate);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    final range = tripDates;
    if (range == null) return;

    final dates = MaterialLocalizations.of(context);
    final start = dates.formatCompactDate(range.start);
    final end = dates.formatCompactDate(range.end);
    tripDatesController.text = '$start – $end';
  }

  @override
  void dispose() {
    nameController.dispose();
    destinationController.dispose();
    tripDatesController.dispose();
    super.dispose();
  }

  String? validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter the trip name';
    }
    return null;
  }

  String? validateDestination(String? value) {
    if (value == null || value.trim().isEmpty) {
      return "Enter the Trip Destination";
    }
    return null;
  }

  String? validateDate(String? value) {
    if (tripDates == null) return "Choose your Date";
    return null;
  }

  void onSave() {
    if (_formKey.currentState!.validate()) {
      final dates = tripDates!;
      final trip = widget.trip;
      if (trip != null) {
        trip.updateDetails(
          title: nameController.text.trim(),
          destination: destinationController.text.trim(),
          startDate: dates.start,
          endDate: dates.end,
        );

        Navigator.pop<Trip>(context, trip);
        return;
      }
      Trip newTrip = Trip(
        title: nameController.text,
        destination: destinationController.text,
        startDate: dates.start,
        endDate: dates.end,
        tripId: widget.tripService!.nextTripId(),
      );

      Navigator.pop<Trip>(context, newTrip);
    }

    return;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trip == null ? 'Create trip' : 'Edit trip'),
      ),
      body: Form(
        key: _formKey,
        child: Column(
          spacing: 20,
          children: [
            // Keep your Trip name, Destination, and Trip dates fields here.
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(labelText: 'Trip name'),
              maxLength: 50,
              validator: validateName,
            ),
            TextFormField(
              controller: destinationController,
              decoration: const InputDecoration(labelText: 'Destination'),
              maxLength: 50,
              validator: validateDestination,
            ),
            TextFormField(
              controller: tripDatesController,
              readOnly: true,
              decoration: const InputDecoration(
                labelText: 'Trip dates',
                hintText: 'Choose start and end dates',
                suffixIcon: Icon(Icons.date_range),
                floatingLabelBehavior: FloatingLabelBehavior.always,
              ),
              validator: validateDate,
              onTap: () async {
                final picked = await showDateRangePicker(
                  context: context,
                  firstDate: DateTime(2000),
                  lastDate: DateTime(2100),
                  initialDateRange: tripDates,
                );

                if (picked == null || !context.mounted) return;

                tripDates = picked;
                final dates = MaterialLocalizations.of(context);
                final start = dates.formatCompactDate(picked.start);
                final end = dates.formatCompactDate(picked.end);
                tripDatesController.text = '$start – $end';
              },
            ),
            Spacer(),

            ElevatedButton(onPressed: onSave, child: const Text('Save trip')),
          ],
        ),
      ),
    );
  }
}
