import 'package:hrm_system/xcore.dart';

sealed class IMembersRepository {
  Future<List<MembersModel>?> getMembers();
}

class MembersRepository extends BaseRepository implements IMembersRepository {
  MembersRepository() : super(path: "MobileStaffManager");

  @override
  Future<List<MembersModel>?> getMembers() async {
    final response = await get('/Member');
    final data = await checkError(response);
    if (data == null) return null;
    return data.map<MembersModel>((e) => MembersModel.fromJson(e)).toList();
  }
}
