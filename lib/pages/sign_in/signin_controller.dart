import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';

class SignInController extends GetxController {
  SignInController({required this.repository});

  final notificationService = Get.find<NotificationService>();
  final remoteConfigService = Get.find<RemoteConfigService>();

  final storage = Get.find<StorageService>();
  final ISignInRepository repository;
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  final isPasswordVisible = true.obs;
  final version = RxString("Unknown");

  @override
  void onInit() {
    super.onInit();
    getVersionPub();
  }

  Future<void> getVersionPub() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      version.value = "${packageInfo.version}+${packageInfo.buildNumber}";
      version.refresh();
    } catch (e) {
      version.value = "Unknown";
    }
  }
  Future<void> onSignIn() async {
    final username = userNameController.text;
    final password = passwordController.text;
    if (username.isEmpty || password.isEmpty) {
      return;
    }
    DialogService.loading();
    final notificationToken = await notificationService.getFirebaseToken();
    final request = SignInRequest(
      username: username,
      password: password,
      sub: storage.sub.value,
      notificationToken: notificationToken
    );
    final result = await repository.signIn(request);
    Get.back();
    if (result != null) {
      await storage.setToken(result);
      Get.offNamed(PagesRoute.page);
    }
  }

  void showLanguage(String? code) {
    Get.dialog(
      SimpleDialog(
        title: Text(
          'select_language'.tr,
          style: const TextStyle(
              fontSize: kFontSize * 1.2, fontWeight: FontWeight.w500),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        insetPadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        children: [
          SimpleDialogOption(
              onPressed: () async {
                Get.updateLocale(const Locale('en', 'US'));
                await storage.setLocale(language: const Locale('en', 'US'));
                Get.back();
              },
              child: ListTile(
                contentPadding: EdgeInsets.zero,
                title: const Text('English'),
                leading: const CircleAvatar(
                  child: Image(
                    image: AssetImage('assets/language/en.png'),
                  ),
                ),
                trailing: code == "en"
                    ? const Icon(
                        Icons.check_circle,
                        color: kSuccessColor,
                      )
                    : null,
              )),
          SimpleDialogOption(
            onPressed: () async {
              Get.updateLocale(const Locale('kh', 'CM'));
              await storage.setLocale(language: const Locale('kh', 'CM'));
              Get.back();
            },
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(
                'ខ្មែរ',
                style: GoogleFonts.battambang(),
              ),
              leading: const CircleAvatar(
                  child: Image(
                image: AssetImage('assets/language/kh.png'),
              )),
              trailing: code == "kh" ? const Icon(Icons.check_circle, color: kSuccessColor,) : null,
            ),
          ),
        ],
      ),
    );
  }
}
