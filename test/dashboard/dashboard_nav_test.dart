import 'package:alzefr_dash/features/home/present/widgets/dashboard_nav.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  for (final size in [
    const Size(390, 690),
    const Size(768, 900),
    const Size(1280, 900),
    const Size(1440, 900),
  ]) {
    testWidgets('DashboardNav has no overflow at $size', (tester) async {
      await _pumpNav(tester, isRail: size.width >= 1024, size: size);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('matches exact route and nested segment, not prefix', (
    tester,
  ) async {
    await _pumpNav(tester, isRail: true, location: '/products/new');
    expect(
      tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex,
      0,
    );

    await _pumpNav(tester, isRail: true, location: '/products-extra');
    expect(
      tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex,
      isNull,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('unknown route does not swallow first destination', (
    tester,
  ) async {
    final router = await _pumpNav(tester, isRail: false, location: '/unknown');
    expect(router.routerDelegate.currentConfiguration.uri.path, '/unknown');

    await tester.tap(find.byType(NavigationDestination).first);
    await tester.pumpAndSettle();

    expect(router.routerDelegate.currentConfiguration.uri.path, '/products');
    expect(tester.takeException(), isNull);
  });

  testWidgets('same section is no-op', (tester) async {
    final router = await _pumpNav(tester, isRail: false, location: '/products');
    await tester.tap(find.byType(NavigationDestination).first);
    await tester.pumpAndSettle();

    expect(router.routerDelegate.currentConfiguration.uri.path, '/products');
    expect(tester.takeException(), isNull);
  });
}

Future<GoRouter> _pumpNav(
  WidgetTester tester, {
  required bool isRail,
  String location = '/products',
  Size size = const Size(1440, 900),
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.resetDevicePixelRatio);
  addTearDown(tester.view.resetPhysicalSize);

  final router = GoRouter(
    initialLocation: location,
    routes: [
      GoRoute(
        path: '/products',
        name: 'products',
        builder: (context, state) => _nav(isRail),
        routes: [
          GoRoute(path: 'new', builder: (context, state) => _nav(isRail)),
        ],
      ),
      for (final (path, name) in const [
        ('/categories', 'categories'),
        ('/working-hours', 'working-hours'),
        ('/site-content', 'site-content'),
        ('/analytics', 'analytics'),
      ])
        GoRoute(
          path: path,
          name: name,
          builder: (context, state) => _nav(isRail),
        ),
      GoRoute(path: '/:unknown', builder: (context, state) => _nav(isRail)),
    ],
  );

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, _) {
        return MaterialApp.router(
          locale: const Locale('ar'),
          routerConfig: router,
          builder: (context, child) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: child ?? const SizedBox.shrink(),
            );
          },
        );
      },
    ),
  );
  await tester.pumpAndSettle();
  return router;
}

Widget _nav(bool isRail) {
  return Scaffold(body: DashboardNav(isRail: isRail));
}
