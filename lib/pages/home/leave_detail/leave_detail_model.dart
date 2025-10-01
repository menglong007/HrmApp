import 'package:hrm_system/pages/home/leave/leave_model.dart';
import 'package:hrm_system/pages/home/leave_form/leave_form_model.dart';

enum FileStatus { exist, downloading, downloaded }

class LeaveDetailModel {
  final String startDate;
  final String endDate;
  final String reason;
  final num amount;
  final LeaveStatus status;
  final LeaveTypeModel leaveType;
  final List<String> attached;
  final String? noteByManager;

  LeaveDetailModel({
    required this.startDate,
    required this.endDate,
    required this.reason,
    required this.status,
    required this.attached,
    required this.leaveType,
    required this.amount,
    this.noteByManager,
  });

  factory LeaveDetailModel.fromJson(Map<String, dynamic> json) {
    return LeaveDetailModel(
      startDate: json['startTime'],
      endDate: json['endTime'],
      reason: json['reason'],
      amount: json['amount'],
      leaveType:
          LeaveTypeModel(id: json['leaveTypeId'], name: json['leaveType']),
      attached: json['attached'].map<String>((e) => e.toString()).toList(),
      status:
          LeaveStatus.values.byName(json['status'].toString().toLowerCase()),
      noteByManager: json['noteByManager'],
    );
  }
}

class LeaveApproveRequest {
  final String? noteByManager;

  LeaveApproveRequest({this.noteByManager});

  Map<String, dynamic> toJson() {
    return {'noteByManager': noteByManager};
  }
}

class LeaveRejectRequest {
  final String? noteByManager;

  LeaveRejectRequest({this.noteByManager});

  Map<String, dynamic> toJson() {
    return {'noteByManager': noteByManager};
  }
}
