import 'package:intl/intl.dart';

class DateGenerator {
  static List<int> generateYears() {
    var now = DateTime.now();
    int length = now.year - 2022;
    if (now.month == 12) {
      length++;
    }
    return List.generate(length, (index) => 2023 + index);
  }

  static List<String> generateMonths(int? year) {
    if (year == null) return [];
    var now = DateTime.now();
    final currentYear = now.year;
    final currentMonth = now.month;
    final List<String> months = [];
    for (int month = 1; month <= 12; month++) {
      if (month == currentMonth + 2 && year == currentYear) {
        return months;
      }
      months.add(DateFormat('MMMM').format(DateTime(currentYear, month)));
      if (year > currentYear) {
        return months;
      }
    }
    return months;
  }
}
