import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class LeaveController extends GetxController {
  LeaveController({required this.repository});

  @override
  void onInit() {
    getLeave();
    super.onInit();
  }

  final leaveList = RxList<LeaveModel>([]);
  final ILeaveRepository repository;
  final selectIndex = RxInt(0);
  final yearFilter = RxInt(DateTime.now().year);
  final monthFilter = RxString(DateFormat('MMMM').format(DateTime.now()));

  List<int> get getYearList => DateGenerator.generateYears();

  List<String> get getMonthList =>
      DateGenerator.generateMonths(yearFilter.value);
  final isLoading = RxBool(true);

  Future<void> getLeave() async {
    isLoading.value = true;
    await Future.delayed(const Duration(milliseconds: 500), () async {
      final result = await repository.getLeave(yearFilter.value,
          DateFormat('MMMM').parse(monthFilter.value).month, selectIndex.value);
      if (result != null) {
        leaveList(result);
      }
      isLoading.value = false;
    });
  }
}
