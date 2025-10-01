import 'package:hrm_system/core/repository/base_repository.dart';

import 'xcore.dart';

sealed class IBorrowSalaryFormRepository {
  Future<bool> addBorrowSalary(BorrowSalaryFormModel model);
}

class BorrowSalaryFormRepository extends BaseRepository
    implements IBorrowSalaryFormRepository {
  BorrowSalaryFormRepository() : super(path: "MobileBorrow");

  @override
  Future<bool> addBorrowSalary(BorrowSalaryFormModel body) async {
    final response = await post('', body.toJson());
    final data = await checkError(response);
    return data != null;
  }
}
