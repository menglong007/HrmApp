import 'package:hrm_system/xcore.dart';

class OverTimeModel {
  final String id;
  final String date;
  final num amountInHours;
  final Status status;
  final String? fullname;

  OverTimeModel({
    required this.id,
    required this.date,
    required this.amountInHours,
    required this.status,
    this.fullname
  });

  factory OverTimeModel.fromJson(Map<String, dynamic> json) {
    return OverTimeModel(
      id: json['id'],
      date: json['date'],
      amountInHours: json['amountInHours'],
      fullname: json.containsKey('fullname') == true ? json['fullname'] : null,
      status: Status.values.byName(json['status'].toString().toLowerCase()),
    );
  }
}