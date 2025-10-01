import 'dart:io';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';

class LeaveTypeModel {
  final String id;
  final String name;

  LeaveTypeModel({
    required this.id,
    required this.name,
  });

  factory LeaveTypeModel.fromJson(Map<String, dynamic> json) {
    return LeaveTypeModel(id: json['id'], name: json['name']);
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    if (runtimeType != other.runtimeType) return false;
    final LeaveTypeModel otherModel = other as LeaveTypeModel;
    return id == otherModel.id && name == otherModel.name;
  }

  @override
  int get hashCode => id.hashCode ^ name.hashCode;
}

class LeaveFormModel {
  final num amount;
  final String startTime;
  final String endTime;
  final String leaveTypeId;
  final String? reason;
  final List<File>? attaches;

  LeaveFormModel({
    required this.amount,
    required this.startTime,
    required this.leaveTypeId,
    required this.endTime,
    required this.attaches,
    required this.reason,
  });

  Future<FormData> toFromData() async {
    final listFiles = await _toByte(attaches);
    final formData = FormData({
      'Amount': amount,
      'StartTime': startTime,
      'EndTime': endTime,
      'LeaveTypeId': leaveTypeId,
      'Reason': reason ?? '',
      'Attaches': listFiles,
    });
    return formData;
  }

  Future<List<MultipartFile>?> _toByte(List<File>? files) async {
    if(files == null) return null;
    final List<MultipartFile> bytesList = [];
    for (final file in files) {
      final bytes = await file.readAsBytes();
      bytesList.add(MultipartFile(bytes, filename: file.path));
    }
    return bytesList;
  }

}