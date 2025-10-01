import 'package:hrm_system/pages/home/xcore.dart';
import 'package:get/get.dart';

class MyScheduleController extends GetxController{
  MyScheduleController({required this.repository});
  final schedules = Rx<List<MyScheduleModel>>([]);
  final IMyScheduleRepository repository;
  final isLoading = RxBool(true);

  @override
  void onInit() {
    super.onInit();
    getMySchedule();
  }

  Future<void> getMySchedule() async {
    isLoading.value = true;
    final result = await repository.getMySchedule();
    if(result != null){
      schedules.value = result;
      schedules.refresh();
    }
    isLoading.value = false;
  }
}