import 'package:hrm_system/pages/company_request/company_request_model.dart';
import 'package:hrm_system/xcore.dart';

sealed class ISignUpRepository {
  Future<String?> signUp(SignUpCompanyRequest request);
}

class SignUpRepository extends BaseRepository implements ISignUpRepository {
  SignUpRepository() : super(path: '');

  @override
  Future<String?> signUp(SignUpCompanyRequest request) async {
    final response = await post('AnonymousCompany', request.toJson());
    final data = await checkError(response);
    if (data == null) return null;
    return data;
  }
}
