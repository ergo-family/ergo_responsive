import 'package:ergo_responsive/ergo_responsive.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ErgoResponsiveNumX', () {
    setUp(() {
      // Design size 400x800, running on a screen that is exactly 400x800
      // This gives us a baseline 1.0 scale factor for all tests.
      ErgoResponsive.init(
        designSize: const Size(400, 800),
        minTextScale: 0.8,
        maxTextScale: 1.4,
      );
      ErgoResponsive.updateScreenSize(const Size(400, 800));
    });

    group('ergoW', () {
      test('scales by width', () {
        expect(100.ergoW, 100.0);

        ErgoResponsive.updateScreenSize(const Size(800, 800));
        expect(100.ergoW, 200.0); // 2.0 scale
      });
    });

    group('ergoH', () {
      test('scales by height', () {
        expect(100.ergoH, 100.0);

        ErgoResponsive.updateScreenSize(const Size(400, 1600));
        expect(100.ergoH, 200.0); // 2.0 scale
      });
    });

    group('ergoS', () {
      test('scales text and clamps to max', () {
        // Screen is huge, scaleWidth is 2.0, clamps to 1.4
        ErgoResponsive.updateScreenSize(const Size(800, 800));
        expect(100.ergoS, 140.0);
      });

      test('scales text and clamps to min', () {
        // Screen is tiny, scaleWidth is 0.1, clamps to 0.8
        ErgoResponsive.updateScreenSize(const Size(40, 80));
        expect(100.ergoS, 80.0);
      });
    });

    group('ergoR and ergoP', () {
      test('use the smaller dimension to prevent distortion', () {
        // Screen is wide (800x400). scaleWidth is 2.0, scaleHeight is 0.5.
        // scaleRadius should be 0.5 (the minimum).
        ErgoResponsive.updateScreenSize(const Size(800, 400));

        expect(100.ergoR, 50.0);
        expect(100.ergoP, 50.0);
      });
    });

    group('ergoVGap and ergoHGap', () {
      test('return scaled SizedBoxes', () {
        // Design is 400x800. Screen is 800x1600 (2.0 scale on both axes).
        // This means scaleRadius (the minimum) is 2.0.
        ErgoResponsive.updateScreenSize(const Size(800, 1600));

        final vGap = 16.ergoVGap;
        expect(vGap, isA<SizedBox>());
        expect(vGap.height, 32.0); // 16 * 2.0
        expect(vGap.width, isNull);

        final hGap = 16.ergoHGap;
        expect(hGap, isA<SizedBox>());
        expect(hGap.width, 32.0); // 16 * 2.0
        expect(hGap.height, isNull);
      });

      test('handles fractional values', () {
        // Reset to 1.0 scale for this test
        ErgoResponsive.updateScreenSize(const Size(400, 800));

        final vGap = 8.5.ergoVGap;
        expect(vGap.height, 8.5);
      });
    });
  });
}
