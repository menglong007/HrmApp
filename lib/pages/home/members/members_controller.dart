import 'package:hrm_system/pages/home/xcore.dart';
import 'package:get/get.dart';

class MembersController extends GetxController{
  MembersController({required this.repository});
  final members = Rx<List<MembersModel>>([]);
  final IMembersRepository repository;
  final isLoading = RxBool(true);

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
      members.refresh();
    }
    isLoading.value = false;
  }
}