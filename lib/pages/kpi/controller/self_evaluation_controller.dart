import 'package:hrm_system/pages/kpi/evaluation_model.dart';
import 'package:hrm_system/pages/kpi/evaluation_repository.dart';
import 'package:get/get.dart';

class SelfEvaluationController extends GetxController with StateMixin<List<EvaluationModel>> {
  SelfEvaluationController({required this.repository});
  final listKPI = Rx<List<EvaluationModel>>([]);

  @override
  void onInit() {
    super.onInit();
    getKPI();

  }
  final IEvaluationRepository repository;
  final yearFilter = RxInt(DateTime.now().year);
  RxStatus userStatus = RxStatus.loading();

  void setYearFilter(dynamic year) {
    if(year == yearFilter.value) return;
    yearFilter.value = year;
    yearFilter.refresh();
    update();
  }

  Future<void> getKPI() async {
    change(null, status: RxStatus.loading());
    final result = await repository.fetchKPI(yearFilter.value);
    if(result == null) {
      change(null, status: RxStatus.error('Error'));
      return;
    }
    if(result.isEmpty){
      change(null, status: RxStatus.empty());
      return;
    }
    listKPI.value = result;
    change(listKPI.value, status: RxStatus.success());
    listKPI.refresh();
  }
}