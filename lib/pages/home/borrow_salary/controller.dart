import 'package:get/get.dart';

import 'xcore.dart';

class BorrowSalaryController extends GetxController {
  BorrowSalaryController({required this.repository});

  final items = Rx<List<BorrowSalaryModel>>([]);
  final IBorrowSalaryRepository repository;
  final isLoading = RxBool(true);
  final yearFilter = RxInt(DateTime.now().year);

  void setYearFilter(dynamic year) {
    if (year == yearFilter.value) return;
    yearFilter.value = year;
    yearFilter.refresh();
    update();
  }

  @override
  void onInit() {
    super.onInit();
    fetch();
  }

  Future<void> fetch() async {
    isLoading.value = true;
    final result = await repository.getsBorrowSalary(yearFilter.value);
    if (result != null) {
      items.value = result;
      items.refresh();
    }
    isLoading.value = false;
  }
}
