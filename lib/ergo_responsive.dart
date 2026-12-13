/// Pixel-perfect scaling, breakpoints, and adaptive layouts for Flutter.
///
/// Designed to be UI-kit agnostic, zero-dependency, and collision-proof.
/// Use the `.ergo*` extensions to scale your widgets without importing
/// heavy packages like `screenutil`.
///
/// ```dart
/// void main() {
///   ErgoResponsive.init(designSize: const Size(375, 812));
///   runApp(const MyApp());
/// }
///
/// // In your UI:
/// Container(
///   width: 100.ergoW,
///   padding: EdgeInsets.all(16.ergoP),
/// )
/// ```
library;

// Core initialization, breakpoints, and math
export 'src/core/responsive_core.dart';
// Extensions: .ergoW, .ergoH, .ergoP, .ergoVGap, etc.
export 'src/extensions/responsive_num_x.dart';
// The ErgoLayout widget wrapper
export 'src/widgets/ergo_layout.dart';
