import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:hrm_system/xcore.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_builder/responsive_builder.dart';


class SignInView extends GetView<SignInController> {
  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: true,
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: (MediaQuery.of(context).orientation == Orientation.portrait) ? AppBar(
          backgroundColor: Colors.white,
          // systemOverlayStyle: const SystemUiOverlayStyle(
          //   systemNavigationBarColor: Colors.white,
          //   statusBarColor: Colors.white,
          //   statusBarIconBrightness: Brightness.dark,
          // ),
        ) : null, // In landscape, remove the AppBar
        body: OrientationLayoutBuilder(
          portrait: (context) => SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: kPadding, vertical: kPadding * 2),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Image(
                    image: const AssetImage("assets/logo.png"),
                    width: Get.width * 0.3,
                    fit: BoxFit.cover,
                  ),
                ),
                const Gap(kSpace * 6),
                Text(
                  "welcome".tr,
                  style: const TextStyle(
                    fontSize: kFontSize * 1.5,
                    color: kPrimaryColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Gap(kSpace / 2),
                Text("welcome_message".tr),
                const Gap(kSpace),
                TextField(
                  expands: false,
                  controller: controller.userNameController,
                  autocorrect: false,
                  enableSuggestions: false,
                  autofocus: true,
                  textAlign: TextAlign.start,
                  onTapOutside: (e) {
                    Get.focusScope?.unfocus();
                  },
                  decoration: InputDecoration(
                    labelText: 'name'.tr,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(kBorderRadius),
                    ),
                    hintText: 'name'.tr,
                    floatingLabelBehavior: FloatingLabelBehavior.always,
                  ),
                ).paddingOnly(
                  left: kPadding * 2,
                  right: kPadding * 2,
                  top: kPadding * 2,
                ),
                Obx(() {
                  return TextField(
                    expands: false,
                    controller: controller.passwordController,
                    textAlign: TextAlign.start,
                    onTapOutside: (e) => Get.focusScope?.unfocus(),
                    obscureText: controller.isPasswordVisible.value,
                    autocorrect: false,
                    decoration: InputDecoration(
                      labelText: 'password'.tr,
                      labelStyle: Get.locale?.languageCode == 'km' ? GoogleFonts.battambang(
                        fontSize: kFontSize * 0.9,
                        fontWeight: FontWeight.w500,
                      ) : null,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius * 2),
                      ),
                      hintText: 'password'.tr,
                      floatingLabelBehavior: FloatingLabelBehavior.always,
                      suffixIcon: IconButton(
                        icon: Icon(controller.isPasswordVisible.value ? EvaIcons.eyeOff : EvaIcons.eye,
                          color: kPrimaryColor,
                        ),
                        onPressed: () {
                          controller.isPasswordVisible.toggle();
                        },
                      ),
                    ),
                  ).paddingOnly(
                    left: kPadding * 2,
                    right: kPadding * 2,
                    top: kPadding * 2,
                  );
                }),
                const Gap(kSpace * 2),
                Container(
                  width: double.infinity,
                  height: Get.height * 0.055,
                  padding: EdgeInsets.symmetric(horizontal: Get.width * 0.03),
                  child: TextButton.icon(
                    onPressed: controller.onSignIn,
                    style: TextButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius),
                      ),
                    ),
                    label: Text(
                      "sign-in".tr,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: kFontSize * 0.9,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    icon: const Icon(
                      EvaIcons.logIn,
                      color: Colors.white,
                    ),
                  ),
                ),
                const Gap(kSpace),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: kPadding * 2,
                    vertical: kPadding,
                  ),
                  child: Obx(() {
                    return Text(
                      "V${controller.version}",
                      style: GoogleFonts.jetBrainsMono(
                        fontSize: kFontSize * 0.9,
                        color: Colors.black87.withValues(alpha: 0.8),
                      ),
                    );
                  })
                ),
              ],
            ),
          ),
          landscape: (context) => const SignInTabletView(),
        ),
        bottomNavigationBar: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: GestureDetector(
            onTap: () {
              Get.toNamed(PagesRoute.companyRequest);
            },
            child: Text(
              "create-account".tr,
              style: TextStyle(
                fontSize: kFontSize * 0.9,
                fontWeight: FontWeight.w600,
                color: kPrimaryColor,
                decoration: TextDecoration.underline,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),
        floatingActionButton: Padding(
          padding: const EdgeInsets.only(bottom: 75.0),
          child: IconButton(
            onPressed: () => controller.showLanguage(Get.locale?.languageCode),
            icon: const Icon(Icons.language),
          ),
        ),
        floatingActionButtonAnimator: FloatingActionButtonAnimator.scaling,
        floatingActionButtonLocation: FloatingActionButtonLocation.endTop,
      ),
    );
  }
}
