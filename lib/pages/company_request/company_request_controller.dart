import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:hrm_system/pages/company_request/company_request_repository.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/color.dart';
import '../../core/service/storage_service.dart';
import '../../core/size.dart';
import '../../share/widget/dialog_loading.dart';
import 'company_request_model.dart';

class CompanyRequestController extends GetxController {
  CompanyRequestController({required this.repository});
  final StorageService storage = Get.find<StorageService>();
  final ISignUpRepository repository;
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController cfPasswordController = TextEditingController();
  TextEditingController companyNameController = TextEditingController();
  TextEditingController locationController = TextEditingController();
  TextEditingController contactController = TextEditingController();
  final isPasswordVisible = true.obs;

  @override
  void onInit() async {
    super.onInit();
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

  Future<void> onSignUp() async {
    final username = userNameController.text;
    final password = passwordController.text;
    final companyName = companyNameController.text;
    final confirmPassword = cfPasswordController.text;
    final contact = contactController.text;
    final location = locationController.text;

    if (username.isEmpty ||
        password.isEmpty ||
        companyName.isEmpty ||
        contact.isEmpty ||
        location.isEmpty ||
        confirmPassword.isEmpty) {
      return;
    }

    if (password != confirmPassword) {
      return;
    }

    DialogService.loading();

    final request = SignUpCompanyRequest(
      username: username,
      password: password,
      location: location,
      name: companyName,
      contact: contact,
    );

    final result = await repository.signUp(request);

    Get.back();

    if (result != null) {
      _showSignInDialog("https://hrm-system-f0b29.web.app/auth/sign-in");
    }
  }

  void _showSignInDialog(String url) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        title: const Text(
          "Sign Up Successful",
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.check_circle, color: Colors.green, size: 60),
            SizedBox(height: 12),
            Text(
              "Your account has been created successfully!",
              textAlign: TextAlign.center,
            ),
          ],
        ),
        actionsAlignment: MainAxisAlignment.end,
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text("Close"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: kPrimaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            onPressed: () {
              launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
            },
            child: const Text("Go to Sign In"),
          ),
        ],
      ),
    );
  }


}
