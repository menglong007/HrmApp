import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class ReportController extends GetxController with StateMixin<List<ReportModel>>{
  ReportController({required this.repository, required this.repositoryStaff});
  @override
  void onInit() {
    getReport();
    super.onInit();
  }
  final IReportRepository repository;
  final IReportStaffRepository repositoryStaff;
  final yearFilter = RxInt(DateTime.now().year);
  final monthFilter = RxString(DateFormat('MMMM').format(DateTime.now()));
  List<int> get getYearList => DateGenerator.generateYears();
  List<String> get getMonthList => DateGenerator.generateMonths(yearFilter.value);

  void getReport() async {
    change(null, status: RxStatus.loading());
    final result = Get.arguments == null ? await repository.getReport(yearFilter.value, DateFormat('MMMM').parse(monthFilter.value).month) : await repositoryStaff.getReport(yearFilter.value, DateFormat('MMMM').parse(monthFilter.value).month, Get.arguments['staffId']);
    if(result == null) {
      change(null, status: RxStatus.error());
      return;
    }
    if(result.isEmpty) {
      change(result, status: RxStatus.empty());
      return;
    }

    change(result, status: RxStatus.success());
    return;
  }
}