import 'package:hrm_system/xcore.dart';

sealed class IAllMemberRepository {
  Future<List<AllMemberModel>?> getMembers();
}

class AllMemberRepository extends BaseRepository implements IAllMemberRepository {
  AllMemberRepository() : super(path: "MobileStaffManager");

  @override
  Future<List<AllMemberModel>?> getMembers() async {
    final response = await get('/AllMember');
    final data = await checkError(response);
    if (data == null) return null;
    return data.map<AllMemberModel>((e) => AllMemberModel.fromJson(e)).toList();
  }
}