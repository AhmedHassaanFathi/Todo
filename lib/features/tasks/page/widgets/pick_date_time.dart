import 'package:intl/intl.dart';
import 'package:flutter/material.dart';

Future<DateTime?> pickDateTime(BuildContext context, {DateTime? initialDate}) async {
  DateTime? pickedDate = await showDatePicker(
    context: context,
    initialDate: initialDate ?? DateTime.now(),
    firstDate: DateTime(2000),
    lastDate: DateTime(2100),
  );

  if (pickedDate == null) return null;

  TimeOfDay? pickedTime = await showTimePicker(
    context: context,
    initialTime: TimeOfDay.fromDateTime(initialDate ?? DateTime.now()),
  );

  if (pickedTime == null) return null;

  return DateTime(
    pickedDate.year,
    pickedDate.month,
    pickedDate.day,
    pickedTime.hour,
    pickedTime.minute,
  );
}


String formatDateTime(DateTime dateTime) {
  return DateFormat("d MMMM, yyyy    hh:mm a").format(dateTime);
}
