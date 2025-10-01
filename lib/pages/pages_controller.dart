import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class PagesController extends GetxController {
  PagesController({required this.repository});

  final index = RxInt(0);

  void onChangeIndex(int i) {
    if (i == index.value) return;
    if (i == 0) {
      final ctl = Get.find<HomeController>();
      ctl.getStatus();
    } else if (i == 1) {
      final ctl = Get.find<PayrollController>();
      ctl.fetchPayroll();
    } else if (i == 3) {
      final ctl = Get.find<MeController>();
      ctl.fetchProfile();
    }
    index.value = i;
  }

  @override
  void onClose() {
    index.value = 0;
    update();
    super.onClose();
  }

  final storage = Get.find<StorageService>();
  final IPagesRepository repository;
}
