import 'package:flutter/widgets.dart';

import 'app_breakpoints.dart';

enum DeviceType { mobile, tablet, desktop }

class DeviceInfo {
  static DeviceType type(BuildContext context) {
    return typeFromWidth(MediaQuery.sizeOf(context).width);
  }

  static DeviceType getDeviceType(BuildContext context) => type(context);

  static DeviceType typeFromWidth(double width) {
    if (width >= Breakpoints.desktopMin) {
      return DeviceType.desktop;
    }

    if (width >= Breakpoints.tabletMin) {
      return DeviceType.tablet;
    }

    return DeviceType.mobile;
  }
}

class DeviceHelper {
  static DeviceType getDeviceType(BuildContext context) {
    return DeviceInfo.type(context);
  }

  static double getResponsiveWidth(BuildContext context) {
    switch (getDeviceType(context)) {
      case DeviceType.desktop:
        return 500;
      case DeviceType.tablet:
        return 400;
      case DeviceType.mobile:
        return 300;
    }
  }

  static double getResponsiveHeight(BuildContext context) {
    switch (getDeviceType(context)) {
      case DeviceType.desktop:
        return 60;
      case DeviceType.tablet:
        return 55;
      case DeviceType.mobile:
        return 50;
    }
  }

  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    final width = MediaQuery.sizeOf(context).width;

    if (width < Breakpoints.tabletMin) return mobile;
    if (width < Breakpoints.desktopMin) return tablet;
    return desktop;
  }

  static double icon(
    BuildContext context, {
    required double mobile,
    required double tablet,
    required double desktop,
  }) {
    return responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}

class AppResponsive {
  static T responsive<T>(
    BuildContext context, {
    required T mobile,
    required T tablet,
    required T desktop,
  }) {
    return DeviceHelper.responsive(
      context,
      mobile: mobile,
      tablet: tablet,
      desktop: desktop,
    );
  }
}

bool isLandscape(BuildContext context) {
  return MediaQuery.of(context).orientation == Orientation.landscape;
}

bool isPortrait(BuildContext context) {
  return MediaQuery.of(context).orientation == Orientation.portrait;
}
