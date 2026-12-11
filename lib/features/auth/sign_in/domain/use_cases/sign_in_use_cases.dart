import 'package:injectable/injectable.dart';

import '../../../../../../core/networking/api_result.dart';
import '../../../../../core/di/dependency_injection.dart';
import '../../../auth/present/blocs/auth_bloc/auth_bloc.dart';
import '../entities/identity_input.dart';
import '../entities/sign_in_req_entity.dart';
import '../repo/sign_in_repo.dart';

@lazySingleton
class SignInUseCases {
  final SignInRepo _repo;
  SignInUseCases(this._repo);
  Future<ApiResult<void>> signIn({required SignInReqEntity signIn}) async {
    final String identity = signIn.email!.value.trim();
    // لا يوجد خادم لتحويل اسم المستخدم إلى بريد؛ الحقل بريد إلكتروني.
    final res = await _repo.signIn(
      signIn: signIn.copyWith(email: IdentityInput.dirty(identity)),
    );
    return res.when(
      success: (_) async {
        // نجاح Firebase Auth وحده يكفي لفتح الداشبورد؛ لا ننتظر تبادل توكن
        // مع خادم خارجي.
        getIt<AuthBloc>().add(const AuthEvent.emitAuthenticated());
        return ApiResult.success(data: null);
      },
      failure: (errorInfo) async {
        return ApiResult.failure(errorInfo: errorInfo);
      },
    );
  }
}
