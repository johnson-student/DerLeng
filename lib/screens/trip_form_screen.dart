import 'package:derleng_flutter/models/trip.dart';
import 'package:derleng_flutter/services/trip_service.dart';
import 'package:derleng_flutter/utils/trip_dates.dart';
import 'package:derleng_flutter/widgets/shared/app_text_field.dart';
import 'package:derleng_flutter/widgets/shared/primary_action_button.dart';
import 'package:flutter/material.dart';

class TripFormScreen extends StatefulWidget {
  final Trip? trip;
  final TripService tripService;

  const TripFormScreen({super.key, required this.tripService, this.trip});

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

    tripDatesController.text = formatTripDateRange(context, range);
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
    if (!_formKey.currentState!.validate()) return;
    final dates = tripDates!;
    final existing = widget.trip;
    final Trip saved;
    if (existing == null) {
      saved = widget.tripService.createTrip(
        title: nameController.text,
        destination: destinationController.text,
        startDate: dates.start,
        endDate: dates.end,
      );
    } else {
      saved = widget.tripService.editTrip(
        existing.tripId,
        title: nameController.text,
        destination: destinationController.text,
        startDate: dates.start,
        endDate: dates.end,
      );
    }
    Navigator.pop(context, saved);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.trip == null ? 'Create trip' : 'Edit trip'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 20,
            children: [
              AppTextField(
                label: 'Trip name',
                controller: nameController,
                validator: validateName,
              ),
              AppTextField(
                label: 'Destination',
                controller: destinationController,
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
                  tripDatesController.text = formatTripDateRange(
                    context,
                    picked,
                  );
                },
              ),
              PrimaryActionButton(label: 'Save trip', onPressed: onSave),
            ],
          ),
        ),
      ),
    );
  }
}
