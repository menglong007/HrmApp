
class OverTimeFormEditModel {
  final String date;
  final String time;
  final String reason;
  final num amountInHours;

  OverTimeFormEditModel({
    required this.date,
    required this.time,
    required this.reason,
    required this.amountInHours
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic> {};
    data['date'] = date;
    data['times'] = time;
    data['reason'] = reason;
    data['amountInHours'] = amountInHours;
    return data;
  }
}