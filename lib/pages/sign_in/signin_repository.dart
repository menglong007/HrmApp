import 'package:hrm_system/xcore.dart';

sealed class ISignInRepository {
  Future<String?> signIn(SignInRequest request);
}

class SignInRepository extends BaseRepository implements ISignInRepository {
  SignInRepository() : super(path: 'AnonymousUser');

  @override
  Future<String?> signIn(SignInRequest request) async {
    final response = await post('/MobileLogin', request.toJson());
    final data = await checkError(response);
    if (data == null) return null;
    return data;
  }
}
