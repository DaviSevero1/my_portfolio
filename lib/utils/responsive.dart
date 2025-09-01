import 'package:flutter/material.dart';
import 'constants.dart';

class Responsive extends StatelessWidget {
  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < AppConstants.mobileBreakpoint;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= AppConstants.mobileBreakpoint &&
      MediaQuery.of(context).size.width < AppConstants.desktopBreakpoint;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= AppConstants.desktopBreakpoint;

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    if (size.width >= AppConstants.desktopBreakpoint) {
      return desktop;
    } else if (size.width >= AppConstants.mobileBreakpoint) {
      return tablet ?? mobile;
    } else {
      return mobile;
    }
  }
}

class ResponsiveValue<T> {
  const ResponsiveValue({
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  final T mobile;
  final T? tablet;
  final T desktop;

  T getValue(BuildContext context) {
    if (Responsive.isDesktop(context)) {
      return desktop;
    } else if (Responsive.isTablet(context)) {
      return tablet ?? mobile;
    } else {
      return mobile;
    }
  }
}
