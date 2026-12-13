import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';

/// Collision-proof extensions on [num] for pixel-perfect scaling.
///
/// These extensions calculate values based on the [ErgoResponsive] engine.
///
/// **Important:** These extensions rely on [ErgoLayout] being present in the
/// widget tree, or [ErgoResponsive.updateScreenSize] being called manually,
/// otherwise they will use the default design size.
extension ErgoResponsiveNumX on num {
  /// Scales this value to the screen width.
  ///
  /// ```dart
  /// 100.ergoW; // Scaled width
  /// ```
  double get ergoW => this * ErgoResponsive.scaleWidth;

  /// Scales this value to the screen height.
  ///
  /// ```dart
  /// 50.ergoH; // Scaled height
  /// ```
  double get ergoH => this * ErgoResponsive.scaleHeight;

  /// Scales this value for font sizes, clamped between the `minTextScale`
  /// and `maxTextScale` defined in [ErgoResponsive.init].
  ///
  /// ```dart
  /// 16.ergoS; // Scaled font size
  /// ```
  double get ergoS => this * ErgoResponsive.scaleText;

  /// Scales this value for border radius.
  ///
  /// Uses the smaller of the width and height scale factors to prevent
  /// distorted (oval) shapes on non-square screens.
  ///
  /// ```dart
  /// 8.ergoR; // Scaled radius
  /// ```
  double get ergoR => this * ErgoResponsive.scaleRadius;

  /// Scales this value for padding and spacing.
  ///
  /// Uses the smaller of the width and height scale factors to ensure
  /// consistent breathing room on all sides.
  ///
  /// ```dart
  /// 16.ergoP; // Scaled padding
  /// ```
  double get ergoP => this * ErgoResponsive.scaleRadius;

  /// A vertically scaled [SizedBox].
  ///
  /// Replaces `SizedBox(height: value.ergoP)`.
  ///
  /// ```dart
  /// Column(
  ///   children: [
  ///     Text('A'),
  ///     16.ergoVGap, // Replaces SizedBox(height: 16.ergoP)
  ///     Text('B'),
  ///   ],
  /// )
  /// ```
  SizedBox get ergoVGap => SizedBox(height: ergoP);

  /// A horizontally scaled [SizedBox].
  ///
  /// Replaces `SizedBox(width: value.ergoP)`.
  ///
  /// ```dart
  /// Row(
  ///   children: [
  ///     Icon(Icons.star),
  ///     8.ergoHGap, // Replaces SizedBox(width: 8.ergoP)
  ///     Text('4.5'),
  ///   ],
  /// )
  /// ```
  SizedBox get ergoHGap => SizedBox(width: ergoP);
}
