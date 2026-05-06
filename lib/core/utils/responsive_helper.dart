import 'package:flutter/widgets.dart';
import 'package:responsive_x_toolkit/responsive_x.dart';

/// Shared responsive helpers backed by responsive_x_toolkit.
abstract final class ResponsiveHelper {
  static bool isTablet(BuildContext context) {
    return MediaQuery.sizeOf(context).width >= 600;
  }

  static double sectionSpacing(BuildContext context) => 20.s(context);
  static double itemSpacing(BuildContext context) => 12.s(context);
  static double cardRadius(BuildContext context) => 16.r(context);
}
