import "package:hrm_system/xcore.dart";

sealed class IPagesRepository {
  Future<bool?> setMessageToken(String value);
}

class PagesRepository extends BaseRepository implements IPagesRepository {
  PagesRepository() :  super(path: 'MobileNotification');

  @override
  Future<bool?> setMessageToken(String value) async {
    final response = await post('', {
      'type': 1,
      'value': value,
    });
    final data = await checkError(response);
    if (data == null) return null;
    return data != null;
  }
}