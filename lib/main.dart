import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'alzafr_dash.dart';
import 'config/env_config.dart';
import 'core/bootstrap/crash_reporting.dart';
import 'core/bootstrap/supabase_bootstrap.dart';
import 'core/bootstrap/web_auth_session.dart';
import 'core/debug/utils/app_observer.dart';

import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/rendering.dart';
import 'package:intl/intl.dart' as intl;
import 'package:intl/intl_standalone.dart';

import 'core/widgets/custom_error_widget.dart';
import 'core/di/dependency_injection.dart';

import 'package:flutter_web_plugins/url_strategy.dart';

import 'package:device_preview/device_preview.dart';

Future<void> main() async {
  try {
    WidgetsFlutterBinding.ensureInitialized();
    // شجرة semantics اختيارية عبر الرابط: تفيد الوصول واختبار الواجهة آلياً.
    if (kIsWeb && Uri.base.queryParameters['semantics'] == 'true') {
      SemanticsBinding.instance.ensureSemantics();
    }
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(options: EnvConfig.config.firebaseOptions);
      // await FirebaseMessagingService.initialize();
    }
    await initSupabaseIfConfigured();
    setupCrashReporting();
    HydratedBloc.storage = await HydratedStorage.build(
      storageDirectory: kIsWeb
          ? HydratedStorageDirectory.web
          : HydratedStorageDirectory((await getTemporaryDirectory()).path),
    );
    Bloc.observer = AppBlocObserver();
    configureDependencies();
    await restoreWebAuthSession();
    await ScreenUtil.ensureScreenSize();
    await findSystemLocale();
    intl.Intl.defaultLocale = 'ar';
    usePathUrlStrategy();
    // if (kDebugMode) {
    //   await SharedPrefHelper.setSecuredString(
    //     key: SharedPrefKeys.jwtToken,
    //     value: '720|oZpdN9poVxzMRxXUdJU85YYpTYbmQSpjSBX4Vgdgb3de16c1',
    //   );
    // await SharedPrefHelper.clearAllData();
    // await SharedPrefHelper.clearAllSecuredData();
    // }
    // final completer = Completer();
    // getIt<AuthBloc>().add(AuthEvent.check(onComplete: completer));
    // await completer.future;
    runApp(
      DevicePreview(
        enabled: false,
        builder: (context) {
          return const AlzafrDash();
        },
      ),
    );
  } catch (e, st) {
    debugPrint('🔥 Firebase init error: $e');
    debugPrint('$st');
    _handleError(error: e, stackTrace: st, context: 'app initialization');
  }
}

void _handleError({
  required Object error,
  required StackTrace stackTrace,
  required String context,
}) {
  debugPrint('🔥 Error ($context): $error');
  debugPrint('$stackTrace');
  runApp(
    CustomErrorWidget(
      errorDetails: FlutterErrorDetails(
        exception: error,
        stack: stackTrace,
        library: 'app',
        context: ErrorDescription(context),
      ),
    ),
  );
}
