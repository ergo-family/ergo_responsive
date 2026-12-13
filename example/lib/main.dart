import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';

void main() {
  // 1. Initialize the engine with a design frame (e.g., iPhone X)
  ErgoResponsive.init(
    designSize: const Size(375, 812),
    minTextScale: 0.8,
    maxTextScale: 1.4,
  );

  runApp(const ErgoExampleApp());
}

/// The root of the example app demonstrating `ergo_responsive`.
class ErgoExampleApp extends StatelessWidget {
  /// Creates the example app.
  const ErgoExampleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return WidgetsApp(
      color: const Color(0xFFF5F5F5),
      home: const ExamplePage(),
      pageRouteBuilder: <T>(settings, builder) => PageRouteBuilder<T>(
        settings: settings,
        // Fixed the wildcard variable rule: use `ctx` instead of `_`
        pageBuilder: (ctx, animation, secondaryAnimation) => builder(ctx),
      ),
    );
  }
}

/// The main page demonstrating the layout swapping.
class ExamplePage extends StatelessWidget {
  /// Creates the example page.
  const ExamplePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: ErgoLayout(
        mobile: () => const MobileView(),
        tablet: () => const TabletView(),
        desktop: () => const DesktopView(),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Mobile View (< 600px)
// -----------------------------------------------------------------------------

/// The layout shown on mobile devices.
class MobileView extends StatelessWidget {
  /// Creates the mobile view.
  const MobileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFFAFAFA),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20.ergoP),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(title: 'Mobile Layout', subtitle: 'Width < 600px'),
              24.ergoVGap,
              _DemoCard(
                title: 'Scaled Dimensions',
                code: 'width: 200.ergoW\nheight: 100.ergoH',
                child: Container(
                  width: 200.ergoW,
                  height: 100.ergoH,
                  decoration: BoxDecoration(
                    color: const Color(0xFF2196F3),
                    borderRadius: BorderRadius.circular(12.ergoR),
                  ),
                  alignment: Alignment.center,
                  child: Text(
                    'Proportional Box',
                    style: TextStyle(
                      color: const Color(0xFFFFFFFF),
                      fontSize: 14.ergoS,
                    ),
                  ),
                ),
              ),
              16.ergoVGap,
              _DemoCard(
                title: 'Smart Padding & Radius',
                code: 'padding: 24.ergoP\nradius: 16.ergoR',
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(24.ergoP),
                  decoration: BoxDecoration(
                    color: const Color(0xFF4CAF50),
                    borderRadius: BorderRadius.circular(16.ergoR),
                  ),
                  child: Text(
                    'Padding and radius scale perfectly with the screen.',
                    style: TextStyle(
                      color: const Color(0xFFFFFFFF),
                      fontSize: 16.ergoS,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Tablet View (600px - 1023px)
// -----------------------------------------------------------------------------

/// The layout shown on tablet devices.
class TabletView extends StatelessWidget {
  /// Creates the tablet view.
  const TabletView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF0F0F0),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(32.ergoP),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(
                title: 'Tablet Layout',
                subtitle: '600px ≤ Width < 1024px',
              ),
              24.ergoVGap,
              _DemoCard(
                title: 'Horizontal Gaps',
                code: '16.ergoHGap',
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        height: 80.ergoH,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE91E63),
                          borderRadius: BorderRadius.circular(12.ergoR),
                        ),
                      ),
                    ),
                    16.ergoHGap,
                    Expanded(
                      child: Container(
                        height: 80.ergoH,
                        decoration: BoxDecoration(
                          color: const Color(0xFF9C27B0),
                          borderRadius: BorderRadius.circular(12.ergoR),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              16.ergoVGap,
              _DemoCard(
                title: 'Static Breakpoints',
                code: 'ErgoResponsive.isTablet',
                child: Row(
                  children: [
                    Text('icon', style: TextStyle(fontSize: 16.ergoS)),
                    12.ergoHGap,
                    Expanded(
                      child: Text(
                        'This view renders because ErgoResponsive.isTablet is true. No BuildContext needed!',
                        style: TextStyle(
                          fontSize: 16.ergoS,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF00796B),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Desktop View (>= 1024px)
// -----------------------------------------------------------------------------

/// The layout shown on desktop devices.
class DesktopView extends StatelessWidget {
  /// Creates the desktop view.
  const DesktopView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFE0E0E0),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(48.ergoP),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const _Header(
                  title: 'Desktop Layout', subtitle: 'Width ≥ 1024px'),
              24.ergoVGap,
              _DemoCard(
                title: 'Adaptive Values',
                code: 'ErgoResponsive.value(mobile: 12, desktop: 24)',
                child: Container(
                  padding: EdgeInsets.all(
                    ErgoResponsive.value(mobile: 12.0, desktop: 24.0),
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF9800),
                    borderRadius: BorderRadius.circular(12.ergoR),
                  ),
                  child: Text(
                    'Padding changes dynamically based on the current breakpoint.',
                    style: TextStyle(
                      color: const Color(0xFFFFFFFF),
                      fontSize: 16.ergoS,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// Shared Helper Widgets
// -----------------------------------------------------------------------------

class _Header extends StatelessWidget {
  const _Header({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 32.ergoS,
            fontWeight: FontWeight.bold,
            color: const Color(0xFF111111),
          ),
        ),
        8.ergoVGap,
        Text(
          subtitle,
          style: TextStyle(
            fontSize: 16.ergoS,
            color: const Color(0xFF666666),
          ),
        ),
      ],
    );
  }
}

class _DemoCard extends StatelessWidget {
  const _DemoCard({
    required this.title,
    required this.code,
    required this.child,
  });

  final String title;
  final String code;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.ergoP),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16.ergoR),
        boxShadow: const [
          BoxShadow(
            color: Color(0x0D000000),
            blurRadius: 10,
            offset: Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16.ergoS,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF111111),
            ),
          ),
          6.ergoVGap,
          Text(
            code,
            style: TextStyle(
              fontSize: 12.ergoS,
              fontFamily: 'monospace',
              color: const Color(0xFF2196F3),
            ),
          ),
          20.ergoVGap,
          child,
        ],
      ),
    );
  }
}
