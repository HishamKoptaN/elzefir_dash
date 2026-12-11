import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/core/errors/models/error_info.dart';
import 'package:alzefr_dash/core/networking/api_result.dart';
import 'package:alzefr_dash/features/auth/auth/domain/repo/auth_repo.dart';
import 'package:alzefr_dash/features/auth/auth/domain/usecases/auth_use_casees.dart';
import 'package:alzefr_dash/features/auth/auth/present/blocs/auth_bloc/auth_bloc.dart';
import 'package:alzefr_dash/features/auth/sign_in/data/models/email_res_model.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/entities/identity_input.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/entities/sign_in_req_entity.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/repo/sign_in_repo.dart';
import 'package:alzefr_dash/features/auth/sign_in/domain/use_cases/sign_in_use_cases.dart';
import 'package:alzefr_dash/features/auth/sign_in/present/blocs/bloc/sign_in_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:form_inputs/form_inputs.dart';

class _FakeAuthRepo implements AuthRepo {
  @override
  Future<ApiResult<void>> check() async => const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> checkFirebase() async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> authToken() async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> signOut() async =>
      const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> firebaseSignOut() async =>
      const ApiResult.success(data: null);
}

class _FakeSignInRepo implements SignInRepo {
  ApiResult<void> result = const ApiResult.success(data: null);

  @override
  Future<ApiResult<void>> signIn({required SignInReqEntity signIn}) async =>
      result;

  @override
  Future<ApiResult<EmailResModel>> getEmail({required String username}) async =>
      const ApiResult.success(data: null);
}

SignInReqEntity _signInData() {
  return SignInReqEntity(
    email: IdentityInput.dirty('user@example.com'),
    password: PasswordFormInput.dirty('secret123'),
  );
}

Future<(AuthBloc, _FakeSignInRepo, SignInBloc)> _setup() async {
  await getIt.reset();
  final authBloc = AuthBloc(AuthUseCases(authRepo: _FakeAuthRepo()));
  getIt.registerSingleton<AuthBloc>(authBloc);
  final repo = _FakeSignInRepo();
  final bloc = SignInBloc(signInUseCases: SignInUseCases(repo));
  addTearDown(() async {
    await bloc.close();
    await authBloc.close();
    await getIt.reset();
  });
  return (authBloc, repo, bloc);
}

bool _isAuthenticated(AuthBloc bloc) {
  return bloc.state.maybeMap(authenticated: (_) => true, orElse: () => false);
}

void main() {
  test('نجاح تسجيل Firebase يضع الجلسة في حالة authenticated', () async {
    final (authBloc, _, bloc) = await _setup();

    bloc.add(SignInEvent.dataChanged(signIn: _signInData()));
    await pumpEventQueue();
    bloc.add(const SignInEvent.signIn());
    await pumpEventQueue();

    expect(_isAuthenticated(authBloc), isTrue);
  });

  test('فشل تسجيل Firebase لا يفتح لوحة التحكم', () async {
    final (authBloc, repo, bloc) = await _setup();
    repo.result = ApiResult.failure(
      errorInfo: const ErrorInfo(message: 'بيانات الدخول غير صحيحة'),
    );

    bloc.add(SignInEvent.dataChanged(signIn: _signInData()));
    await pumpEventQueue();
    bloc.add(const SignInEvent.signIn());
    await pumpEventQueue();

    expect(_isAuthenticated(authBloc), isFalse);
    expect(
      bloc.state.maybeMap(loaded: (_) => true, orElse: () => false),
      isTrue,
    );
  });
}
