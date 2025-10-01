import 'package:hrm_system/core/date_generator.dart';
import 'package:hrm_system/pages/kpi/evaluation_model.dart';
import 'package:hrm_system/pages/kpi/evaluation_repository.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class MemberEvaluationController extends GetxController
    with StateMixin<List<MemberEvaluationModel>> {
  MemberEvaluationController({required this.repository});

  @override
  void onInit() {
    super.onInit();
    getKPI();
  }

  final IEvaluationRepository repository;
  final yearFilter = RxInt(DateTime.now().year);
  final monthFilter = RxString(DateFormat('MMMM').format(DateTime.now()));

  List<int> get getYearList => DateGenerator.generateYears();

  List<String> get getMonthList => DateGenerator.generateMonths(yearFilter.value);

  Future<void> getKPI() async {
    change(null, status: RxStatus.loading());
    final result = await repository.fetchMemberKPI(DateFormat('MMMM').parse(monthFilter.value).month, yearFilter.value);
    if (result == null) {
      change(null, status: RxStatus.error('Error'));
      return;
    }
    if (result.isEmpty) {
      change(null, status: RxStatus.empty());
      return;
    }
    change(result, status: RxStatus.success());
  }
}
