import 'package:hrm_system/xcore.dart';

class OvertimeDetailModel {
  final String date;
  final String fullName;
  final String times;
  final String reason;
  final String createAt;
  final Status status;
  final num amountInHours;
  final String? noteByManager;

  OvertimeDetailModel({
    required this.date,
    required this.reason,
    required this.status,
    required this.fullName,
    required this.times,
    required this.createAt,
    required this.amountInHours,
    this.noteByManager
  });

  factory OvertimeDetailModel.fromJson(Map<String, dynamic> json) {
    return OvertimeDetailModel(
      date: json['date'],
      reason: json['reason'],
      status: Status.values.byName(json['status'].toString().toLowerCase()),
      fullName: json['fullname'],
      times: json['times'],
      createAt: json['cratedAt'],
      amountInHours: json['amountInHours'],
      noteByManager: json['noteByManager']
    );
  }
}


class OverTimeApproveRequest {
  final String? noteByManager;

  OverTimeApproveRequest({this.noteByManager});

  Map<String, dynamic> toJson() {
    return {'noteByManager': noteByManager};
  }
}

class OverTimeRejectRequest {
  final String? noteByManager;

  OverTimeRejectRequest({this.noteByManager});

  Map<String, dynamic> toJson() {
    return {'noteByManager': noteByManager};
  }
}