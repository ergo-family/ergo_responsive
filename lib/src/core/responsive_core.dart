import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// The standard screen breakpoints used by [ErgoResponsive].
enum ErgoBreakpoint {
  /// Screens smaller than 600 logical pixels.
  mobile,

  /// Screens between 600 and 1023 logical pixels.
  tablet,

  /// Screens 1024 logical pixels and wider.
  desktop,
}

/// The core configuration and math engine for `ergo_responsive`.
///
/// This class handles the global screen size state, breakpoint calculations,
/// and the scaling factors used by the `.ergo*` extensions.
class ErgoResponsive {
  ErgoResponsive._();

  static Size _designSize = const Size(375, 812);
  static double _minTextScale = 0.8;
  static double _maxTextScale = 1.4;

  static double _screenWidth = 375;
  static double _screenHeight = 812;

  /// Initializes the scaling engine.
  ///
  /// Call this once in your `main()` function before `runApp`.
  ///
  /// [designSize] is the frame size used by your designer (e.g., Figma).
  /// [minTextScale] and [maxTextScale] prevent fonts from becoming unreadable
  /// on tiny screens or absurdly large on tablets.
  static void init({
    required Size designSize,
    double minTextScale = 0.8,
    double maxTextScale = 1.4,
  }) {
    _designSize = designSize;
    _minTextScale = minTextScale;
    _maxTextScale = maxTextScale;
  }

  /// Updates the internal screen size.
  ///
  /// This is called automatically by the [ErgoLayout] widget on every layout pass.
  /// You do not need to call this manually.
  static void updateScreenSize(Size size) {
    _screenWidth = size.width;
    _screenHeight = size.height;
  }

  /// The raw scaling factor for the screen width.
  static double get scaleWidth => _screenWidth / _designSize.width;

  /// The raw scaling factor for the screen height.
  static double get scaleHeight => _screenHeight / _designSize.height;

  /// The scaling factor for text, clamped between `minTextScale` and `maxTextScale`.
  static double get scaleText {
    return scaleWidth.clamp(_minTextScale, _maxTextScale);
  }

  /// The scaling factor for radius and padding.
  ///
  /// Uses the smaller of the width and height scales to prevent
  /// distorted shapes on non-square screens.
  static double get scaleRadius => math.min(scaleWidth, scaleHeight);

  /// The current breakpoint based on the screen width.
  static ErgoBreakpoint get breakpoint {
    if (_screenWidth >= 1024) return ErgoBreakpoint.desktop;
    if (_screenWidth >= 600) return ErgoBreakpoint.tablet;
    return ErgoBreakpoint.mobile;
  }

  /// Whether the current screen width is below 600 logical pixels.
  static bool get isMobile => breakpoint == ErgoBreakpoint.mobile;

  /// Whether the current screen width is between 600 and 1023 logical pixels.
  static bool get isTablet => breakpoint == ErgoBreakpoint.tablet;

  /// Whether the current screen width is 1024 logical pixels or wider.
  static bool get isDesktop => breakpoint == ErgoBreakpoint.desktop;

  /// Whether the screen is taller than it is wide.
  static bool get isPortrait => _screenHeight >= _screenWidth;

  /// Whether the screen is wider than it is tall.
  static bool get isLandscape => _screenWidth > _screenHeight;

  /// Returns a value based on the current breakpoint.
  ///
  /// If [desktop] is not provided, it falls back to [tablet].
  /// If [tablet] is not provided, it falls back to [mobile].
  ///
  /// ```dart
  /// final padding = ErgoResponsive.value(mobile: 8.0, desktop: 16.0);
  /// ```
  static T value<T>({
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    switch (breakpoint) {
      case ErgoBreakpoint.desktop:
        return desktop ?? tablet ?? mobile;
      case ErgoBreakpoint.tablet:
        return tablet ?? mobile;
      case ErgoBreakpoint.mobile:
        return mobile;
    }
  }
}
