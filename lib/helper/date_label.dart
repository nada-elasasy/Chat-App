import 'package:flutter/material.dart';

/// Whole calendar days between two dates, ignoring the time of day.
int daysBetween(DateTime from, DateTime to) =>
    DateTime.utc(to.year, to.month, to.day)
        .difference(DateTime.utc(from.year, from.month, from.day))
        .inDays;

String dateLabel(BuildContext context, DateTime date) {
  final days = daysBetween(date, DateTime.now());
  if (days == 0) return 'Today';
  if (days == 1) return 'Yesterday';
  return MaterialLocalizations.of(context).formatShortDate(date);
}
