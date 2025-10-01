import 'package:hrm_system/core/repository/base_repository.dart';

import 'xcore.dart';

sealed class IBorrowSalaryFormEditRepository {
  Future<bool> update(String id, BorrowSalaryFormEditModel model);

  Future<bool?> remove(String id);
}

class BorrowSalaryFormEditRepository extends BaseRepository
    implements IBorrowSalaryFormEditRepository {
  BorrowSalaryFormEditRepository() : super(path: "MobileBorrow");

  @override
  Future<bool> update(String id, BorrowSalaryFormEditModel body) async {
    final response = await put('/$id', body.toJson());
    final data = await checkError(response);
    return data != null;
  }

  @override
  Future<bool?> remove(String id) async {
    final response = await delete("/$id");
    final data = await checkError(response);
    return data != null;
  }
}
