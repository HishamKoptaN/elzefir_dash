import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/utils/device_helper.dart';

class AuthSizes {
  static double fieldWidth(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    if (width < Breakpoints.tabletMin) return width * .9;
    return 600;
  }

  static double fieldHeight(BuildContext context) {
    return 65.h;
  }

  static double buttonWidth(BuildContext context) {
    final width = MediaQuery.of(context).size.width;

    if (width < Breakpoints.tabletMin) {
      return double.infinity;
    }

    if (width < Breakpoints.desktopMin) {
      return 500;
    }

    return 597;
  }
}
