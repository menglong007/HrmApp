enum LeaveStatus {
  pending,
  approved,
  rejected,
  cancelled,
}
class LeaveModel {
  final String id;
  final String startTime;
  final num amount;
  final String? fullname;
  final LeaveStatus status;

  LeaveModel({
    required this.id,
    required this.startTime,
    required this.amount,
    required this.status,
    required this.fullname,
  });

  factory LeaveModel.fromJson(Map<String, dynamic> json) {
    return LeaveModel(
      id: json['id'],
      startTime: json['startTime'],
      amount: json['amount'],
      fullname: json.containsKey('fullname') == true ? json['fullname'] : null,
      status: LeaveStatus.values.byName(json['status'].toString().toLowerCase()),
    );
  }
}