import 'package:hrm_system/xcore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicyView extends GetView<PrivacyPolicyController> {
  const PrivacyPolicyView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
        backgroundColor: Get.isDarkMode ? null : Colors.white,
        surfaceTintColor: kPrimaryColor.withValues(alpha: 0.8),
        // systemOverlayStyle: SystemUiOverlayStyle(
        //   systemNavigationBarColor: Get.isDarkMode ? Colors.black : Theme.of(context).scaffoldBackgroundColor,
        //   statusBarIconBrightness: Get.isDarkMode ? Brightness.light : Brightness.dark,
        // ),
      ),
      body: Obx(() {
        if(controller.isLoading.value) {
          return const LoadingWidget();
        }
        return WebViewWidget(controller: controller.webViewController);
      }),
    );
  }
}
