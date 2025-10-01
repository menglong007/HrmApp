
import 'package:hrm_system/core/constant.dart';
import 'package:hrm_system/pages/home/attendance/attendance_model.dart';

class ReportItem {
  final String at;
  final String type;
  final String note;
  final String location;

  ReportItem({
    required this.at,
    required this.type,
    required this.note,
    required this.location,
  });

  factory ReportItem.fromJson(Map<String, dynamic> json) {
    return ReportItem(
      at: json['at'],
      type: statusMap[json['type'] ?? ''] ?? '',
      note: json['note'],
      location: json['location'],
    );
  }
}

class ReportModel {
  final String date;
  final List<TableItemModel> items;

  ReportModel({
    required this.date,
    required this.items,
  });

  factory ReportModel.fromJson(Map<String, dynamic> json) {
    return ReportModel(
      date: json['date'],
      items: List<TableItemModel>.from(json['attendances'].map<TableItemModel>((x) => TableItemModel.formJson(x))),
    );
  }
}