import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/services/trip_service.dart';
import 'package:flutter/material.dart';

class TripFormScreen extends StatefulWidget {
  final TripService tripService;
  const TripFormScreen({super.key, required this.tripService});

  @override
  State<TripFormScreen> createState() => _TripFormScreenState();
}

class _TripFormScreenState extends State<TripFormScreen> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final destinationController = TextEditingController();
  DateTimeRange? tripDates;
  final tripDatesController = TextEditingController();
  int _nextId = 1;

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
      Trip newTrip = Trip(
        title: nameController.text,
        destination: destinationController.text,
        startDate: dates.start,
        endDate: dates.end,
        tripId: _nextId,
      );

      _nextId++;
      Navigator.pop<Trip>(context, newTrip);
    }

    return;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create trip')),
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

                if (picked == null || !mounted) return;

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
