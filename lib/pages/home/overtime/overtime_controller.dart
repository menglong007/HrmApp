import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class OvertimeController extends GetxController with StateMixin<List<OverTimeModel>?> {
  OvertimeController({required this.repository});
  @override
  void onInit() {
    getOverTimeList();
    super.onInit();
  }
  final isListEmpty = RxnBool(null);
  final IOverTimeRepository repository;
  final yearFilter = RxInt(DateTime.now().year);
  final monthFilter = RxString(DateFormat('MMMM').format(DateTime.now()));
  final selectIndex = RxInt(0);
  List<int> get getYearList => DateGenerator.generateYears();
  List<String> get getMonthList => DateGenerator.generateMonths(yearFilter.value);

  Future<void> getOverTimeList() async {
    change(null, status: RxStatus.loading());
    final result = await repository.getListOverTimeModel(yearFilter.value, DateFormat('MMMM').parse(monthFilter.value).month, selectIndex.value);
    if(result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    if(result.isEmpty) {
      change(result, status: RxStatus.empty());
      isListEmpty.value = true;
      return;
    }
    change(result, status: RxStatus.success());
    isListEmpty.value = false;
  }
}