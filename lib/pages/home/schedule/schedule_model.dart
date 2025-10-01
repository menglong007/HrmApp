
class ScheduleModel {
  final String id;
  final String type;
  final String start;
  final String end;
  final int breakTime;
  final bool? isWork;

  ScheduleModel({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    required this.breakTime,
    this.isWork,
  });

  factory ScheduleModel.fromJson(Map<String, dynamic> json) {
    return ScheduleModel(
      id: json['id'],
      type: json['type'],
      start: json['start'],
      end: json['end'],
      breakTime: json['breakTime'],
      isWork: json['isWork'],
    );
  }
}