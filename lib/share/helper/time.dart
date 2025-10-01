import 'package:flutter/material.dart';

class KTimeOfDay {
  static TimeOfDay fromString(String time) {
    final now = DateTime.now();
    if (time.length < 5) {
      return TimeOfDay(hour: now.hour, minute: 0);
    }
    time = time.substring(0, 5);
    final times = time.split(":");
    if (times.length < 2) {
      return TimeOfDay(
        hour: int.parse(times[0]),
        minute: 0,
      );
    }
    return TimeOfDay(
      hour: int.parse(times[0]),
      minute: int.parse(times[1]),
    );
  }

  static String toText(TimeOfDay time) {
    final hour = time.hour.toString().padLeft(2, '0');
    final minute = time.minute.toString().padLeft(2, '0');
    final type = time.period.name.toUpperCase();
    return '$hour:$minute $type';
  }
}
