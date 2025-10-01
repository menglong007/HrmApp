import 'package:hrm_system/xcore.dart';

sealed class IDeletedAccountRepository {
  Future<bool?> onDeletedAccount();
}

class DeletedAccountRepository extends BaseRepository
    implements IDeletedAccountRepository {
  DeletedAccountRepository() : super(path: "MobileUser");

  @override
  Future<bool?> onDeletedAccount() async {
    final response = await delete('/');
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }
}
