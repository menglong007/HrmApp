import 'package:hrm_system/xcore.dart';

sealed class IAttendanceRepository {
  Future<List<LocationModel>?> getLocation(double lat, double long);
  Future<List<TableItemModel>?> getToday();
  Future<String?> onCheckIn(CheckModel checkIn);
  Future<String?> onCheckOut(CheckModel checkIn);
  Future<String?> onCheckInFor(CheckModel checkIn);
  Future<String?> onCheckOutFor(CheckModel checkIn);
  Future<InfoModel?> getStatus();
}

class AttendanceRepository extends BaseRepository implements IAttendanceRepository {
  AttendanceRepository() : super(path: 'MobileAttendance');

  @override
  Future<List<LocationModel>?> getLocation(double lat, double long) async {
    final response = await get('/Location?Latitude=$lat&Longitude=$long');
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<LocationModel>((e) => LocationModel.fromJson(e)).toList();
  }

  @override
  Future<List<TableItemModel>?> getToday() async {
    final response = await get("/Today");
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<TableItemModel>((e) => TableItemModel.formJson(e)).toList();
  }

  @override
  Future<String?> onCheckIn(CheckModel checkIn) async {
    final response = await post('/CheckIn', checkIn.toJson());
    final data = await checkError(response);
    if(data != null) {
      return data['status'];
    }
    return 'S';
  }

  @override
  Future<String?> onCheckOut(CheckModel checkOut) async {
    final response = await post('/CheckOut', checkOut.toJson());
    final data = await checkError(response);
    if(data != null) {
      return data['status'];
    }
    return 'S';
  }

  @override
  Future<String?> onCheckInFor(CheckModel checkIn) async {
    final response = await post('/CheckInFor', checkIn.toJson());
    final data = await checkError(response);
    if(data != null) {
      return data['status'];
    }
    return 'S';
  }

  @override
  Future<String?> onCheckOutFor(CheckModel checkOut) async {
    final response = await post('/CheckOutFor', checkOut.toJson());
    final data = await checkError(response);
    if(data != null) {
      return data['status'];
    }
    return 'S';
  }

  @override
  Future<InfoModel?> getStatus() async {
    final response = await get('/Status');
    final data = await checkError(response);
    if(data == null) return null;
    return InfoModel.fromJson(data);
  }
}

sealed class IAttendanceStaffRepository {
  Future<List<TableItemModel>?> getToday({required String staffId});
}

class AttendanceStaffRepository extends BaseRepository implements IAttendanceStaffRepository {
  AttendanceStaffRepository() : super(path: "MobileStaffManager");

  @override
  Future<List<TableItemModel>?> getToday({required String staffId}) async {
    final response = await get("/AttendanceToday/$staffId");
    final data = await checkError(response);
    if(data == null) return null;
    return data.map<TableItemModel>((e) => TableItemModel.formJson(e)).toList();
  }
}