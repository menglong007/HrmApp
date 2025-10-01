import 'package:hrm_system/xcore.dart';
import 'package:get/get.dart';

class AllMembersController extends GetxController{
  AllMembersController({required this.repository});
  final members = Rx<List<AllMemberModel>>([]);
  final IAllMemberRepository repository;
  final isLoading = RxBool(true);
  final listFilter = Rx<List<AllMemberModel>>([]);

  @override
  void onInit() {
    super.onInit();
    getMembers();
  }

  Future<void> getMembers() async {
    isLoading.value = true;
    final result = await repository.getMembers();
    if(result != null){
      members.value = result;
      listFilter.value = result;
      members.refresh();
      listFilter.refresh();
    }
    isLoading.value = false;
  }

  void filterMembers(String query) {
    if(query.isEmpty) {
      listFilter.value = members.value;
      listFilter.refresh();
      return;
    }
    final filteredMembers = listFilter.value.where((element) => element.staff.toLowerCase().contains(query.toLowerCase())).toList();
    listFilter.value = filteredMembers;
    listFilter.refresh();
  }
}