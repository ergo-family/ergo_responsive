import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';

/// A widget that swaps layouts based on the screen size.
///
/// This widget acts as the driver for the entire `ergo_responsive` package.
/// By placing [ErgoLayout] at the root of your app (or any subtree), it
/// automatically updates the internal screen size on every layout pass.
/// This allows you to use `.ergoW`, `.ergoS`, and `ErgoResponsive.isMobile`
/// anywhere in your app without passing `BuildContext` around.
///
/// It also drastically improves readability by replacing verbose `MediaQuery`
/// and `if/else` trees with a clean, declarative API.
///
/// ```dart
/// ErgoLayout(
///   mobile: () => const MobileView(),
///   tablet: () => const TabletView(),
///   desktop: () => const DesktopView(),
/// )
/// ```
class ErgoLayout extends StatefulWidget {
  /// Creates an [ErgoLayout].
  const ErgoLayout({
    super.key,
    required this.mobile,
    this.tablet,
    this.desktop,
  });

  /// The widget to display on mobile screens (width < 600).
  final Widget Function() mobile;

  /// The widget to display on tablet screens (600 <= width < 1024).
  ///
  /// If omitted, it will fall back to [mobile].
  final Widget Function()? tablet;

  /// The widget to display on desktop screens (width >= 1024).
  ///
  /// If omitted, it will fall back to [tablet], then [mobile].
  final Widget Function()? desktop;

  @override
  State<ErgoLayout> createState() => _ErgoLayoutState();
}

class _ErgoLayoutState extends State<ErgoLayout> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Update the global engine so .ergoW, ErgoResponsive.isMobile, etc.,
        // reflect the current screen size.
        ErgoResponsive.updateScreenSize(constraints.biggest);

        // Determine which layout to return based on breakpoints
        if (ErgoResponsive.isDesktop && widget.desktop != null) {
          return widget.desktop!();
        } else if (ErgoResponsive.isTablet && widget.tablet != null) {
          return widget.tablet!();
        } else {
          return widget.mobile();
        }
      },
    );
  }
}
