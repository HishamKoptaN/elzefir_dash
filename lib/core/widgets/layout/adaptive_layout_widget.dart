import 'package:material_ui/material_ui.dart';

import '../../responsive/app_breakpoints.dart';
import '../../responsive/device_helper.dart' show DeviceType;

DeviceType getDeviceType(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  return _typeFromWidth(width);
}

DeviceType getDeviceTypeFromConstraints(BoxConstraints constraints) {
  return _typeFromWidth(constraints.maxWidth);
}

DeviceType _typeFromWidth(double width) {
  if (width < Breakpoints.tabletMin) return DeviceType.mobile;
  if (width < Breakpoints.desktopMin) return DeviceType.tablet;
  return DeviceType.desktop;
}

T responsiveValue<T>({
  required BuildContext context,
  required T mobile,
  required T tablet,
  required T desktop,
}) {
  switch (getDeviceType(context)) {
    case DeviceType.mobile:
      return mobile;
    case DeviceType.tablet:
      return tablet;
    case DeviceType.desktop:
      return desktop;
  }
}

class AdaptiveValue<T> {
  final BuildContext context;
  final T mobile;
  final T tablet;
  final T desktop;

  AdaptiveValue({
    required this.context,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  T build() => responsiveValue(
    context: context,
    mobile: mobile,
    tablet: tablet,
    desktop: desktop,
  );
}

bool isLandscape(BuildContext context) =>
    MediaQuery.of(context).orientation == Orientation.landscape;
bool isPortrait(BuildContext context) =>
    MediaQuery.of(context).orientation == Orientation.portrait;

class AdaptiveLayout extends StatelessWidget {
  const AdaptiveLayout({
    super.key,
    required this.mobileLayout,
    required this.tabletLayout,
    required this.desktopLayout,
  });

  final WidgetBuilder mobileLayout;
  final WidgetBuilder tabletLayout;
  final WidgetBuilder desktopLayout;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final type = getDeviceTypeFromConstraints(constraints);
        switch (type) {
          case DeviceType.mobile:
            return mobileLayout(context);
          case DeviceType.tablet:
            return tabletLayout(context);
          case DeviceType.desktop:
            return desktopLayout(context);
        }
      },
    );
  }
}
