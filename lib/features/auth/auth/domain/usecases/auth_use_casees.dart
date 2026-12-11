import 'package:injectable/injectable.dart';
import '../../../../../../core/networking/api_result.dart';
import '../repo/auth_repo.dart';

@Singleton()
class AuthUseCases {
  final AuthRepo authRepo;
  AuthUseCases({required this.authRepo});
  /// جلسة Firebase Auth وحدها تحدد حالة الدخول؛ لا يوجد خادم خارجي.
  Future<ApiResult<void>> check() async {
    return await authRepo.checkFirebase();
  }

  Future<ApiResult<void>> authToken() async {
    return await authRepo.checkFirebase();
  }

  Future<ApiResult<void>> signOut() async {
    await authRepo.signOut();
    return await authRepo.firebaseSignOut();
  }
}
