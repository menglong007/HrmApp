import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class MeRoute {
  static const String editProfile = '/edit_profile';
  static const String privacyPolicy = '/privacy_policy';
  static const String deleteAccount = '/delete_account';

  static final routes = [
    GetPage(
      name: editProfile,
      page: () => const EditProfileView(),
      binding: EditProfileBinding(),
    ),
    GetPage(
      name: privacyPolicy,
      page: () => const PrivacyPolicyView(),
      binding: PrivacyPolicyBinding(),
    ),
    GetPage(
      name: deleteAccount,
      page: () => const DeletedAccountView(),
      binding: DeletedAccountBinding(),
    ),
  ];
}