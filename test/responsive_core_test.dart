import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoResponsive Core', () {
    setUp(() {
      // Reset to a known state before every test
      ErgoResponsive.init(designSize: const Size(375, 812));
      ErgoResponsive.updateScreenSize(const Size(375, 812));
    });

    group('Scaling Math Edge Cases', () {
      test('calculates exact scale factors', () {
        ErgoResponsive.init(designSize: const Size(400, 800));
        ErgoResponsive.updateScreenSize(const Size(800, 1200));

        expect(ErgoResponsive.scaleWidth, 2.0); // 800 / 400
        expect(ErgoResponsive.scaleHeight, 1.5); // 1200 / 800
      });

      test('handles 0 screen size without dividing by zero', () {
        ErgoResponsive.updateScreenSize(Size.zero);
        expect(ErgoResponsive.scaleWidth, 0.0);
        expect(ErgoResponsive.scaleHeight, 0.0);
        // Should not throw
      });

      test('clamps text scale strictly between min and max', () {
        ErgoResponsive.init(
          designSize: const Size(400, 800),
          minTextScale: 0.8,
          maxTextScale: 1.2,
        );

        // Huge screen (raw scale is 2.0)
        ErgoResponsive.updateScreenSize(const Size(800, 800));
        expect(ErgoResponsive.scaleText, 1.2);

        // Tiny screen (raw scale is 0.1)
        ErgoResponsive.updateScreenSize(const Size(40, 80));
        expect(ErgoResponsive.scaleText, 0.8);
      });

      test('allows custom clamping overrides', () {
        ErgoResponsive.init(
          designSize: const Size(400, 800),
          minTextScale: 0.5,
          maxTextScale: 2.0,
        );

        // Huge screen (raw scale is 2.0)
        ErgoResponsive.updateScreenSize(const Size(800, 800));
        expect(ErgoResponsive.scaleText, 2.0);
      });
    });

    group('Breakpoint Boundary Edge Cases', () {
      test('switches to tablet exactly at 600px', () {
        // 599 is still mobile
        ErgoResponsive.updateScreenSize(const Size(599, 800));
        expect(ErgoResponsive.isMobile, isTrue);
        expect(ErgoResponsive.isTablet, isFalse);

        // 600 is tablet
        ErgoResponsive.updateScreenSize(const Size(600, 800));
        expect(ErgoResponsive.isMobile, isFalse);
        expect(ErgoResponsive.isTablet, isTrue);
      });

      test('switches to desktop exactly at 1024px', () {
        // 1023 is still tablet
        ErgoResponsive.updateScreenSize(const Size(1023, 800));
        expect(ErgoResponsive.isTablet, isTrue);
        expect(ErgoResponsive.isDesktop, isFalse);

        // 1024 is desktop
        ErgoResponsive.updateScreenSize(const Size(1024, 800));
        expect(ErgoResponsive.isTablet, isFalse);
        expect(ErgoResponsive.isDesktop, isTrue);
      });
    });

    group('Orientation Edge Cases', () {
      test('square screen (width == height) is considered portrait', () {
        ErgoResponsive.updateScreenSize(const Size(500, 500));
        expect(ErgoResponsive.isPortrait, isTrue);
        expect(ErgoResponsive.isLandscape, isFalse);
      });

      test('landscape correctly detected by 1px difference', () {
        ErgoResponsive.updateScreenSize(const Size(501, 500));
        expect(ErgoResponsive.isPortrait, isFalse);
        expect(ErgoResponsive.isLandscape, isTrue);
      });
    });

    group('Adaptive Values Edge Cases', () {
      test('returns tablet value on tablet screens', () {
        ErgoResponsive.updateScreenSize(const Size(800, 1200));
        final result = ErgoResponsive.value(
          mobile: 'm',
          tablet: 't',
          desktop: 'd',
        );
        expect(result, 't');
      });

      test('falls back to tablet if desktop is null', () {
        ErgoResponsive.updateScreenSize(const Size(1440, 900)); // Desktop
        final result = ErgoResponsive.value(
          mobile: 'm',
          tablet: 't',
          // desktop omitted
        );
        expect(result, 't'); // Falls back to tablet
      });

      test('falls back to mobile if both tablet and desktop are null', () {
        ErgoResponsive.updateScreenSize(const Size(1440, 900)); // Desktop
        final result = ErgoResponsive.value(
          mobile: 'm',
          // tablet and desktop omitted
        );
        expect(result, 'm'); // Falls back to mobile
      });
    });
  });
}
