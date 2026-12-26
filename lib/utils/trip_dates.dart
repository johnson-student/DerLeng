import 'package:flutter/material.dart';

String formatTripDate(BuildContext context, DateTime date) {
  return MaterialLocalizations.of(context).formatMediumDate(date);
}

String formatTripDateRange(BuildContext context, DateTimeRange range) {
  final format = MaterialLocalizations.of(context).formatCompactDate;
  return '${format(range.start)} – ${format(range.end)}';
}
