import 'dart:io';
import 'package:get/get_connect/http/src/multipart/form_data.dart';
import 'package:get/get_connect/http/src/multipart/multipart_file.dart';

class UpdateLeaveFormModel {
  final num amount;
  final String startTime;
  final String endTime;
  final String leaveTypeId;
  final String? reason;
  final List<File>? attaches;
  final List<String> oldAttaches;

  UpdateLeaveFormModel({
    required this.amount,
    required this.startTime,
    required this.leaveTypeId,
    required this.endTime,
    required this.attaches,
    required this.reason,
    required this.oldAttaches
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
      'OldAttaches': oldAttaches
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