import "dart:io";
import "package:hrm_system/xcore.dart";
import "package:get/get_connect/http/src/multipart/form_data.dart";
import "package:get/get_connect/http/src/multipart/multipart_file.dart";

sealed class IEditProfileRepository {
  Future<MyProfileModel?> getProfile();

  Future<bool?> updateProfile(String username, File? image);

  onSignOut(String body);
}

class EditProfileRepository extends BaseRepository
    implements IEditProfileRepository {
  EditProfileRepository() : super(path: "MobileUser");

  @override
  Future<void> onSignOut(String body) async {
    await get('/SignOut/$body');
  }

  @override
  Future<MyProfileModel?> getProfile() async {
    final response = await get('/MyProfile');
    final data = await checkError(response);
    if (data == null) return null;
    if (data['email'] == 'string') data['email'] = "Unknown";
    return MyProfileModel.fromJson(data);
  }

  @override
  Future<bool?> updateProfile(String username, File? image) async {
    final bytes = await image?.readAsBytes();
    final formData = FormData({
      "Username": username,
      "Profile":
          image != null ? MultipartFile(bytes, filename: image.path) : null,
    });
    final response = await put("/", formData);
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }
}
