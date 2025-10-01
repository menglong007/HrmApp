import 'package:hrm_system/pages/home/xcore.dart';
import 'package:get/get.dart';

class ScheduleController extends GetxController{
  ScheduleController({required this.repository});
  final schedules = Rx<List<ScheduleModel>>([]);
  final IScheduleRepository repository;
  final isLoading = RxBool(true);

  @override
  void onInit() {
    super.onInit();
    getSchedule();
  }

  Future<void> getSchedule() async {
    isLoading.value = true;
    final result = await repository.getSchedule(Get.parameters['id']!);
    if(result != null){
      schedules.value = result;
      schedules.refresh();
    }
    isLoading.value = false;
  }
}