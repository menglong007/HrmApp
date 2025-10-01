import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:quickalert/quickalert.dart';

class MeController extends GetxController with StateMixin<MyProfileModel> {
  MeController({required this.repository});
  String username = "";
  @override
  void onInit() {
    super.onInit();
    fetchProfile();
    getVersionPub();
  }

  final IEditProfileRepository repository;
  final storage = Get.find<StorageService>();
  final version = RxString("Unknown");

  Future<void> fetchProfile() async {
    change(null, status: RxStatus.loading());
    final result = await repository.getProfile();
    if (result == null) {
      await Get.find<StorageService>().setLogout();
      await Get.offAllNamed(PagesRoute.splashScreen);
      return change(null, status: RxStatus.error());
    }
    username = result.username;
    return change(result, status: RxStatus.success());
  }

  Future<void> getVersionPub() async {
    try {
      PackageInfo packageInfo = await PackageInfo.fromPlatform();
      version.value = "${packageInfo.version}+${packageInfo.buildNumber}";
    } catch (e) {
      version.value = "Unknown";
    }
  }

  void onLogout() async {
    await QuickAlert.show(
      context: Get.context!,
      title: "Confirm",
      type: QuickAlertType.confirm,
      text: "Do you want to logout?",
      barrierDismissible: false,
      confirmBtnText: "Yes",
      onConfirmBtnTap: () async {
        await repository.onSignOut("$username/${storage.sub.value}");
        await Get.find<StorageService>().setLogout();
        await Get.offAllNamed(PagesRoute.splashScreen);
      },
    );
  }

  void showLanguage(String? code) async {
    await Get.dialog(
      SimpleDialog(
        title: Text(
          'select_language'.tr,
          style: const TextStyle(fontSize: kFontSize * 1.2, fontWeight: FontWeight.w500),
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius)),
        insetPadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        children: [
          SimpleDialogOption(
            onPressed: () async {
              if (Get.locale?.languageCode != 'en') {
                await storage.setLocale(language: const Locale('en', 'US'));
                Get.updateLocale(const Locale('en', 'US'));
                Get.back();
              }
            },
            child: ListTile(
              contentPadding: EdgeInsets.zero,
              title: const Text('English'),
              leading: const CircleAvatar(
                child: Image(
                  image: AssetImage('assets/language/en.png'),
                ),
              ),
              trailing: code == "en" ? const Icon(Icons.check_circle, color: kSuccessColor) : null,
            ),
          ),
          // Khmer Option
          SimpleDialogOption(
            onPressed: () async {
              if (Get.locale?.languageCode != 'kh') {
                await storage.setLocale(language: const Locale('kh', 'CM'));
                Get.updateLocale(const Locale('kh', 'CM'));
                Get.back();
              }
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
                ),
              ),
              trailing: code == "kh" ? const Icon(Icons.check_circle, color: kSuccessColor) : null,
            ),
          ),
        ],
      ),
    );
  }

  void showTheme(BuildContext context) {
    Get.dialog(
      SimpleDialog(
        title: Text(
          'theme'.tr,
          style: const TextStyle(
              fontSize: kFontSize * 1.2, fontWeight: FontWeight.w500),
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        insetPadding: EdgeInsets.zero,
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        backgroundColor:
            Get.isDarkMode ? Theme.of(context).cardColor : Colors.white,
        surfaceTintColor:
            Get.isDarkMode ? Theme.of(context).cardColor : Colors.white,
        children: [
          SimpleDialogOption(
            onPressed: () async {
              final isLight =
                  MediaQuery.of(context).platformBrightness == Brightness.light;
              await Get.find<StorageService>().setTheme(mode: ThemeMode.system);
              if (isLight) {
                Get.changeTheme(lightTheme);
              } else {
                Get.changeTheme(darkTheme);
              }
              Get.back();
            },
            child: ListTile(
              leading: const Icon(Icons.phone_android),
              contentPadding: EdgeInsets.zero,
              title: Text('system'.tr),
            ),
          ),
          SimpleDialogOption(
            onPressed: () async {
              Get.changeTheme(lightTheme);
              await Get.find<StorageService>().setTheme(mode: ThemeMode.light);
              Get.back();
            },
            child: ListTile(
              leading: const Icon(Icons.light_mode),
              contentPadding: EdgeInsets.zero,
              title: Text('light'.tr),
            ),
          ),
          SimpleDialogOption(
            onPressed: () async {
              Get.changeTheme(darkTheme);
              await Get.find<StorageService>().setTheme(mode: ThemeMode.dark);
              Get.back();
            },
            child: ListTile(
              leading: const Icon(Icons.dark_mode),
              contentPadding: EdgeInsets.zero,
              title: Text('dark'.tr),
            ),
          ),
        ],
      ),
    );
  }
}
