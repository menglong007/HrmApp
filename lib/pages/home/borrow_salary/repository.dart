import 'package:hrm_system/core/repository/base_repository.dart';

import 'xcore.dart';

sealed class IBorrowSalaryRepository {
  Future<List<BorrowSalaryModel>?> getsBorrowSalary(int year);
}

class BorrowSalaryRepository extends BaseRepository
    implements IBorrowSalaryRepository {
  BorrowSalaryRepository() : super(path: "MobileBorrow");

  @override
  Future<List<BorrowSalaryModel>?> getsBorrowSalary(int year) async {
    final response = await get('/$year');
    final data = await checkError(response);
    if (data == null) return null;
    return data
        .map<BorrowSalaryModel>((e) => BorrowSalaryModel.fromJson(e))
        .toList();
  }
}
