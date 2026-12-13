import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoLayout Widget', () {
    // Helper to wrap the widget in Directionality (required for text)
    Widget buildTestWidget() {
      return Directionality(
        textDirection: TextDirection.ltr,
        child: ErgoLayout(
          mobile: () => const Text('Mobile'),
          tablet: () => const Text('Tablet'),
          desktop: () => const Text('Desktop'),
        ),
      );
    }

    testWidgets('renders mobile layout on small screens', (tester) async {
      tester.view.physicalSize = const Size(375, 812);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Mobile'), findsOneWidget);
      expect(find.text('Tablet'), findsNothing);
      expect(find.text('Desktop'), findsNothing);
    });

    testWidgets('renders tablet layout on medium screens', (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Mobile'), findsNothing);
      expect(find.text('Tablet'), findsOneWidget);
      expect(find.text('Desktop'), findsNothing);
    });

    testWidgets('renders desktop layout on large screens', (tester) async {
      tester.view.physicalSize = const Size(1440, 900);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(buildTestWidget());

      expect(find.text('Mobile'), findsNothing);
      expect(find.text('Tablet'), findsNothing);
      expect(find.text('Desktop'), findsOneWidget);
    });

    testWidgets('updates ErgoResponsive static engine on build',
        (tester) async {
      tester.view.physicalSize = const Size(800, 1200);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // Reset to default state before test
      ErgoResponsive.updateScreenSize(const Size(375, 812));
      expect(ErgoResponsive.isMobile, isTrue);

      await tester.pumpWidget(buildTestWidget());

      // After pumping, the layout builder should have updated the engine
      expect(ErgoResponsive.isTablet, isTrue);
    });
  });
}
