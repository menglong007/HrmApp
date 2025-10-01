import 'dart:io';

import 'package:hrm_system/xcore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:url_launcher/url_launcher.dart';

class HomeController extends GetxController {
  HomeController(
      {required this.repository, required this.repositoryAttendance});

  @override
  void onInit() {
    super.onInit();
    showUpdate();
    init();
  }

  final isLoading = RxBool(true);
  final profile = Rxn<MyProfileModel>(null);
  final IHomeRepository repository;
  final IAttendanceRepository repositoryAttendance;
  final statusShow = Rx<InfoModel>(InfoModel(status: "Unknown", overtime: 0, leave: 0));
  final isLoadingStatus = RxBool(true);

  Future<void> init() async {
    await fetchProfile();
    await getStatus();
  }

  Future<void> requestPermissionNotification() async {
    final status = await Permission.notification.status;
    if (status.isDenied) {
      await Permission.notification.request();
    }
  }

  Future<void> showUpdate() async {
    final getConfig = await RemoteConfigService().fetchRemoteConfig();
    if (getConfig.toVersion == getConfig.version) {
      return;
    }
    if (Platform.isIOS) {
      Get.dialog(
        barrierDismissible: !getConfig.forceUpdate,
        CupertinoAlertDialog(
          title: const Text('New version'),
          content: Text('Version ${getConfig.toVersion}  is available. Please update now. Current version is ${getConfig.version}'),
          actions: <CupertinoDialogAction>[
            CupertinoDialogAction(
              isDestructiveAction: false,
              onPressed: () {
                final url = 'https://apps.apple.com/kh/app/hrm_system-gm/id6480026024';
                launchURL(url);
              },
              child: const Text('Update now', style: TextStyle(color: Colors.blueAccent)),
            ),
          ],
        ),
      );
    } else {
      Get.dialog(
        barrierDismissible: !getConfig.forceUpdate,
        AlertDialog(
          backgroundColor: Colors.white,
          title: const Text("Update available"),
          content: Text('Version ${getConfig.toVersion}  is available. Please update now. Current version is ${getConfig.version}'),
          actions: [
            TextButton(
              onPressed: () {
                final url = 'https://play.google.com/store/apps/details?id=one.eventhub.hrm_system&hl=en';
                launchURL(url);
              },
              child: const Text("Update now", style: TextStyle(color: kPrimaryColor)),
            ),
          ],
        ),
      );
    }
  }

  Future<void> fetchProfile() async {
    isLoading(true);
    final result = await repository.getProfile();
    if (result == null) {
      profile.value = MyProfileModel(
        username: "Username",
        contract: "Unknown",
        profile:
            "https://www.pngitem.com/pimgs/m/146-1468479_my-profile-icon-blank-profile-picture-circle-hd.png",
      );
      isLoading(false);
      return;
    }
    profile.value = result;
    profile.value!.profile?.replaceFirst(
        '/', "https://storage.googleapis.com/hrm_system-bucket-public/");
    isLoading(false);
  }

  Future<void> getStatus() async {
    isLoadingStatus(true);
    final result = await repositoryAttendance.getStatus();
    if (result != null) {
      statusShow.value = result;
      statusShow.refresh();
    }
    isLoadingStatus(false);
  }

  void launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw 'Could not launch $url';
    }
  }
}
