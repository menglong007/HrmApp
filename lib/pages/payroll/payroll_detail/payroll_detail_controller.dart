import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';

class PayrollDetailController extends GetxController with StateMixin<PayrollDetailModel> {
  PayrollDetailController({required this.repository});
  @override
  void onInit() {
    getPayrollDetail();
    super.onInit();
  }
  final IPayrollDetailRepository repository;
  final payroll = Rxn<PayrollDetailModel>();
  Future<void> getPayrollDetail() async {
    final data = await repository.getPayrollDetail(Get.parameters['id']!);
    if(data == null) {
      change(null, status: RxStatus.error('Error'));
      return;
    }
    payroll.value = data;
    change(payroll.value, status: RxStatus.success());
    payroll.refresh();
  }

  Future<void> downloadFile() async {
    DialogService.loading();
    final data = await repository.downloadFile(Get.parameters['id']!);
    Get.back();
    if(data == null) return;
    final result = await Share.shareXFiles([
      XFile.fromData(data, name: '${DateTime.timestamp()}.pdf', mimeType: 'application/pdf'),
    ]);

    if (result.status == ShareResultStatus.success) {
    }
  }
}