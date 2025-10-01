import 'package:hrm_system/xcore.dart';
import 'package:eva_icons_flutter/eva_icons_flutter.dart';
import 'package:flutter_svg/svg.dart';
import 'package:gap/gap.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignInTabletView extends GetView<SignInController> {
  const SignInTabletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row (
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: Stack(
            children: [
              Positioned.fill(
                child: SvgPicture.asset(
                  "assets/background.svg",
                  fit: BoxFit.fill,
                  colorFilter: const ColorFilter.mode(kPrimaryColor, BlendMode.srcIn),
                ),
              ),
              Center(
                child: SizedBox(
                  width: Get.width * 0.2,
                  child: const ClipRRect(
                    borderRadius: BorderRadius.all(Radius.circular(kBorderRadius * 4)),
                    child: Image(
                      image: AssetImage("assets/logo.png"),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              top: Get.height * 0.14,
            ),
            child: Center(
              child: Column(
                children: [
                  const Gap(kSpace),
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
                  TextField(
                    expands: false,
                    controller: controller.userNameController,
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
                    left: kPadding * 8,
                    right: kPadding * 8,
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
                      left: kPadding * 8,
                      right: kPadding * 8,
                      top: kPadding * 2,
                    );
                  }),
                  const Gap(kSpace * 2),
                  TextButton.icon(
                    onPressed: controller.onSignIn,
                    style: TextButton.styleFrom(
                      backgroundColor: kPrimaryColor,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(kBorderRadius ),
                      ),
                      minimumSize: Size(Get.width, Get.height * 0.055),
                      maximumSize: Size(Get.width, Get.height * 0.055),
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
                  ).paddingOnly(
                    top: kPadding * 2,
                    left: kPadding * 8,
                    right: kPadding * 8,
                  ),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
