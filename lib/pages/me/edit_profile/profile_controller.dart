import 'dart:io';
import 'package:hrm_system/xcore.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

class EditProfileController extends GetxController {
  EditProfileController({required this.repository});

  @override
  void onInit() {
    fetchProfile();
    super.onInit();
  }

  TextEditingController userNameController = TextEditingController();
  TextEditingController emailNameController = TextEditingController();
  final profileController = Get.find<MeController>();
  final homeController = Get.find<HomeController>();
  final IEditProfileRepository repository;
  final userProfile =  Rxn<dynamic> (null);
  final isLoading = RxBool(true);
  final oldProfile = Rxn<MyProfileModel>(null);

  Future<void> fetchProfile() async {
    isLoading(true);
    final result = await repository.getProfile();
    if(result != null) {
      userNameController.text = result.username;
      emailNameController.text = result.contract ?? "";
      userProfile.value = result.profile;
      oldProfile.value = result;
      isLoading(false);
      return;
    }
  }

  Future<void> onUpdateProfile() async {
    final dynamic result;
    if(userProfile.value is String) {
      DialogService.loading();
      result = await repository.updateProfile(userNameController.text, null);
      Get.back();
      if(result != true) {
        profileController.fetchProfile();
        homeController.fetchProfile();
        return;
      }
    } else if (userProfile.value is File){
      DialogService.loading();
      result = await repository.updateProfile(userNameController.text, userProfile.value);
      Get.back();
      if(result != true) {
        profileController.fetchProfile();
        homeController.fetchProfile();
        return;
      }
    }
  }
}