
class MyScheduleModel {
  final String id;
  final String type;
  final String start;
  final String end;
  final int breakTime;
  final bool? isWork;

  MyScheduleModel({
    required this.id,
    required this.type,
    required this.start,
    required this.end,
    required this.breakTime,
    this.isWork,
  });

  factory MyScheduleModel.fromJson(Map<String, dynamic> json) {
    return MyScheduleModel(
      id: json['id'],
      type: json['type'],
      start: json['start'],
      end: json['end'],
      breakTime: json['breakTime'],
      isWork: json['isWork'],
    );
  }
}