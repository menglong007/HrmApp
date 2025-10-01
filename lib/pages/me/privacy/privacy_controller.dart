import 'package:get/get.dart';
import 'package:webview_flutter/webview_flutter.dart';

class PrivacyPolicyController extends GetxController {
  late final WebViewController webViewController;
  RxBool isLoading = true.obs;

  @override
  void onInit() async{
    super.onInit();
    webViewController = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setNavigationDelegate(
        NavigationDelegate(
          onProgress: (int progress) {
            if (progress == 100) {
              isLoading.value = false;
            }
          },
        ),
      )
      ..loadRequest(Uri.parse('https://app-policy-hrm_system.web.app'));
  }
}
