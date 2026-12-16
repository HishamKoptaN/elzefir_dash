import 'package:alzefr_dash/core/di/dependency_injection.dart';
import 'package:alzefr_dash/features/categories/domain/use_cases/categories_use_cases.dart';
import 'package:alzefr_dash/features/categories/present/blocs/bloc/categories_bloc.dart';
import 'package:alzefr_dash/features/home/present/home.dart';
import 'package:alzefr_dash/features/notifications/domain/entities/notification_entity.dart';
import 'package:alzefr_dash/features/notifications/domain/usecases/notifications_use_cases.dart';
import 'package:alzefr_dash/features/notifications/present/bloc/notifications_bloc.dart';
import 'package:alzefr_dash/features/notifications/present/view/notifications_view.dart';
import 'package:alzefr_dash/features/profile/present/views/profile_view.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

import 'fakes/categories_repo_fake.dart';
import 'fakes/notifications_repo_fake.dart';

/// يهيّئ HomeView مع بلوكات وهمية وراوتر بمسارات بديلة.
Future<void> pumpHomeView(
  WidgetTester tester, {
  List<List<NotificationEntity>> notifications = const [],
}) async {
  await getIt.reset();
  getIt.registerSingleton<CategoriesBloc>(
    CategoriesBloc(
      categoriesUseCases: CategoriesUseCases(
        categoriesRepo: FakeCategoriesRepo(),
      ),
    ),
  );
  getIt.registerSingleton<NotificationsBloc>(
    NotificationsBloc(
      NotificationsUseCases(FakeNotificationsRepo(notifications)),
    ),
  );
  addTearDown(() async {
    await getIt.reset();
  });
  final router = GoRouter(
    initialLocation: '/home',
    routes: [
      GoRoute(
        path: '/home',
        builder: (_, _) =>
            const HomeView(title: 'اختبار', child: Text('محتوى')),
      ),
      GoRoute(
        path: '/notifications',
        name: NotificationsView.routeName,
        builder: (_, _) =>
            Scaffold(appBar: AppBar(), body: const Text('إشعارات')),
      ),
      GoRoute(
        path: '/profile',
        name: ProfileView.routeName,
        builder: (_, _) => Scaffold(appBar: AppBar(), body: const Text('ملف')),
      ),
    ],
  );
  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      builder: (context, _) => MaterialApp.router(routerConfig: router),
    ),
  );
  await tester.pumpAndSettle();
}
