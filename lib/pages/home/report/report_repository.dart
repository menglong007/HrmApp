import 'package:hrm_system/xcore.dart';

sealed class IReportRepository {
  Future<List<ReportModel>?> getReport(int year, int month);
}

class ReportRepository extends BaseRepository implements IReportRepository {
  ReportRepository() : super(path: 'MobileAttendance');

  @override
  Future<List<ReportModel>?> getReport(int year, int month) async {
    final response = await get('?year=$year&month=$month');
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<ReportModel>((e) => ReportModel.fromJson(e)).toList();
  }
}

sealed class IReportStaffRepository {
  Future<List<ReportModel>?> getReport(int year, int month, String staffId);
}

class ReportStaffRepository extends BaseRepository implements IReportStaffRepository {
  ReportStaffRepository() : super(path: "MobileStaffManager");

  @override
  Future<List<ReportModel>?> getReport(int year, int month, String staffId) async {
    final response = await get('/Attendances/$staffId?year=$year&month=$month');
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<ReportModel>((e) => ReportModel.fromJson(e)).toList();
  }
}