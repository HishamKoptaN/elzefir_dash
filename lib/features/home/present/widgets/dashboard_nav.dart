import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/extensions/theme_ext.dart';
import '../../../analytics/present/view/analytics_view.dart';
import '../../../categories/present/view/widgets/categories_view.dart';
import '../../../products/present/view/products_view.dart';
import '../../../services/present/view/services_view.dart';
import '../../../site_content/present/view/site_content_view.dart';
import '../../../working_hours/present/view/working_hours_view.dart';

class DashboardNav extends StatelessWidget {
  const DashboardNav({super.key, required this.isRail});

  final bool isRail;

  static const _destinations = [
    (
      route: ProductsView.routeName,
      label: 'المنتجات',
      icon: Icons.restaurant_menu_outlined,
      selectedIcon: Icons.restaurant_menu,
    ),
    (
      route: CategoriesView.routeName,
      label: 'التصنيفات',
      icon: Icons.category_outlined,
      selectedIcon: Icons.category,
    ),
    (
      route: ServicesView.routeName,
      label: 'الخدمات',
      icon: Icons.home_repair_service_outlined,
      selectedIcon: Icons.home_repair_service,
    ),
    (
      route: WorkingHoursView.routeName,
      label: 'ساعات العمل',
      icon: Icons.schedule_outlined,
      selectedIcon: Icons.schedule,
    ),
    (
      route: SiteContentView.routeName,
      label: 'نصوص الموقع',
      icon: Icons.article_outlined,
      selectedIcon: Icons.article,
    ),
    (
      route: AnalyticsView.routeName,
      label: 'التحليلات',
      icon: Icons.analytics_outlined,
      selectedIcon: Icons.analytics,
    ),
  ];

  int? _selectedIndex(BuildContext context) {
    final location = GoRouterState.of(context).matchedLocation;
    final index = _destinations.indexWhere(
      (d) => _isDestinationSelectedForLocation(location, d.route),
    );
    return index < 0 ? null : index;
  }

  bool _isDestinationSelected(BuildContext context, int index) {
    final location = GoRouterState.of(context).matchedLocation;
    return _isDestinationSelectedForLocation(
      location,
      _destinations[index].route,
    );
  }

  static bool _isDestinationSelectedForLocation(
    String location,
    String route,
  ) {
    final path = '/$route';
    return location == path || location.startsWith('$path/');
  }

  /// هل الموقع الحالي أحد أقسام الشريط؟ عندها لا نعرض زر رجوع.
  static bool isSectionLocation(String location) {
    return _destinations.any(
      (destination) =>
          _isDestinationSelectedForLocation(location, destination.route),
    );
  }

  void _onSelected(BuildContext context, int index) {
    if (_isDestinationSelected(context, index)) {
      return;
    }
    context.goNamed(_destinations[index].route);
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selectedIndex(context);
    if (isRail) {
      return NavigationRail(
        selectedIndex: selected,
        onDestinationSelected: (index) {
          return _onSelected(context, index);
        },
        labelType: .all,
        backgroundColor: context.colorScheme.surfaceContainer,
        indicatorColor: context.colorScheme.primary.withValues(alpha: 0.12),
        destinations: [
          for (final d in _destinations)
            NavigationRailDestination(
              icon: Icon(d.icon),
              selectedIcon: Icon(d.selectedIcon),
              label: Text(d.label, style: context.textTheme.labelLarge),
              padding: .symmetric(vertical: 8.h),
            ),
        ],
      );
    }
    return NavigationBar(
      // NavigationBar requires an index; unknown routes do not suppress taps.
      selectedIndex: selected ?? 0,
      onDestinationSelected: (index) {
        return _onSelected(context, index);
      },
      height: 64.h,
      labelBehavior: .alwaysShow,
      destinations: [
        for (final d in _destinations)
          NavigationDestination(
            icon: Icon(d.icon),
            selectedIcon: Icon(d.selectedIcon),
            label: d.label,
          ),
      ],
    );
  }
}
