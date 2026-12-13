# ergo_responsive

[![pub package](https://img.shields.io/pub/v/ergo_responsive.svg)](https://pub.dev/packages/ergo_responsive)
[![License: BSD-3-Clause](https://img.shields.io/badge/License-BSD--3--Clause-blue.svg)](https://github.com/ergo-family/ergo_responsive/blob/main/LICENSE)

**Pixel-perfect scaling, breakpoints, and adaptive layouts for Flutter.**

`ergo_responsive` is a lightweight, zero-dependency replacement for `screenutil` and verbose `MediaQuery` checks. It is strictly UI-kit agnostic, meaning it works perfectly with Material, Cupertino, or your own custom design system.

It provides **collision-proof** extensions (no more `.w` or `.h` clashing with other packages) and a declarative layout wrapper that keeps your `build` methods clean and readable.

---

## Table of Contents

- [Installation](#installation)
- [Quick Start](#quick-start)
- [API Reference](#api-reference)
  - [Initialization](#initialization)
  - [Pixel-Perfect Scaling](#pixel-perfect-scaling)
  - [Layout Shortcuts](#layout-shortcuts)
  - [Breakpoints (No Context)](#breakpoints-no-context)
  - [The Readability Wrapper](#the-readability-wrapper)
  - [Adaptive Values](#adaptive-values)
- [License](#license)

---

## Installation

Add `ergo_responsive` to your `pubspec.yaml`:

```yaml
dependencies:
  ergo_responsive: ^1.0.0
```

## Quick Start

### 1. Initialize the Engine

Call `ErgoResponsive.init` once in your `main()` function, passing your Figma/design frame size.

```dart
import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';

void main() {
  ErgoResponsive.init(
    designSize: const Size(375, 812), // iPhone X frame
    minTextScale: 0.8, // Clamp fonts on tiny screens
    maxTextScale: 1.4, // Clamp fonts on tablets
  );
  runApp(const MyApp());
}
```

### 2. Wrap Your App

Place `ErgoLayout` near the root of your app. It updates the screen size automatically on rotation or resizing, and swaps the UI if you provide different layouts.

```dart
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ErgoLayout(
      mobile: () => const MobileView(),
      desktop: () => const DesktopView(),
    );
  }
}
```

### 3. Scale Everything

Use the `.ergo*` extensions anywhere in your UI.

```dart
Container(
  width: 200.ergoW,                    // Scaled to screen width
  height: 100.ergoH,                   // Scaled to screen height
  padding: EdgeInsets.all(16.ergoP),   // Scaled padding
  decoration: BoxDecoration(
    borderRadius: BorderRadius.circular(12.ergoR), // Scaled radius
  ),
  child: Text(
    'Hello',
    style: TextStyle(fontSize: 20.ergoS), // Scaled font (with clamping)
  ),
)
```

---

## API Reference

### Initialization

| Function                                                        | Description                                |
| :-------------------------------------------------------------- | :----------------------------------------- |
| `ErgoResponsive.init({designSize, minTextScale, maxTextScale})` | Sets the design frame and clamping limits. |

### Pixel-Perfect Scaling (`num`)

All extensions are prefixed with `ergo` to guarantee zero collisions with `screenutil`, `sizer`, or custom extensions.

| Getter   | Description                                                                           |
| :------- | :------------------------------------------------------------------------------------ |
| `.ergoW` | Scales the value based on screen width.                                               |
| `.ergoH` | Scales the value based on screen height.                                              |
| `.ergoS` | Scales the value for fonts, clamped between `minTextScale` and `maxTextScale`.        |
| `.ergoR` | Scales the value for radius (uses the smaller of width/height to prevent distortion). |
| `.ergoP` | Scales the value for padding/spacing (uses the smaller of width/height).              |

### Layout Shortcuts (`num`)

Stop writing `SizedBox(height: 16.ergoP)`.

| Widget Getter | Description                                        |
| :------------ | :------------------------------------------------- |
| `16.ergoVGap` | A vertically scaled `SizedBox(height: 16.ergoP)`.  |
| `16.ergoHGap` | A horizontally scaled `SizedBox(width: 16.ergoP)`. |

### Breakpoints (No Context)

Because `ErgoLayout` updates the global screen size, you can check breakpoints anywhere in your app—even outside of widgets—without passing `BuildContext`.

| Static Getter                | Description                      |
| :--------------------------- | :------------------------------- |
| `ErgoResponsive.isMobile`    | `true` if width `< 600`.         |
| `ErgoResponsive.isTablet`    | `true` if `600 <= width < 1024`. |
| `ErgoResponsive.isDesktop`   | `true` if width `>= 1024`.       |
| `ErgoResponsive.isPortrait`  | `true` if height `>= width`.     |
| `ErgoResponsive.isLandscape` | `true` if width `> height`.      |

### The Readability Wrapper

Replace ugly `if/else` trees and `MediaQuery` checks.

**The old way:**

```dart
Widget build(BuildContext context) {
  final width = MediaQuery.of(context).size.width;
  return width > 1024
      ? DesktopLayout()
      : width > 600
          ? TabletLayout()
          : MobileLayout();
}
```

**The Ergo way:**

```dart
Widget build(BuildContext context) {
  return ErgoLayout(
    mobile: () => const MobileLayout(),
    tablet: () => const TabletLayout(),
    desktop: () => const DesktopLayout(),
  );
}
```

### Adaptive Values

Return a specific value based on the current breakpoint. If a higher breakpoint is omitted, it falls back to the lower one.

```dart
final padding = ErgoResponsive.value(
  mobile: 12.0,
  tablet: 16.0,
  desktop: 24.0,
);
```

## Why Ergo?

- **Zero collisions:** No `.w`, `.h`, or `.sp` that break when you import another package.
- **No context:** Breakpoints and scaling work globally.
- **UI-Kit Agnostic:** Works with any design system.
- **Clamping built-in:** Text scales, but never to the point of being unreadable.

## License

BSD 3-Clause. See the [LICENSE](https://github.com/ergo-family/ergo_responsive/blob/main/LICENSE) file for details.
