import 'package:hrm_system/xcore.dart';

sealed class IHomeRepository {
   Future<MyProfileModel?> getProfile();
}

class HomeRepository extends BaseRepository implements IHomeRepository {
  HomeRepository() : super(path: "MobileUser");

  @override
  Future<MyProfileModel?> getProfile() async {
    final response = await get('/MyProfile');
    final data = await checkError(response);

    if(data == null) return null;
    if(data['email'] == 'string') data['email'] = "Unknown";
    if(data['profile'] == 'string') data['profile'] = "https://www.pngitem.com/pimgs/m/146-1468479_my-profile-icon-blank-profile-picture-circle-hd.png";
    return MyProfileModel.fromJson(data);
  }

}