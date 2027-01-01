import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';

void main() {
  const text = 'From SSW · Gusts 13\u00a0km/h';

  /// Whether "km" and "h" share a line for every width of the text.
  Future<bool> staysWhole(
    WidgetTester tester,
    Widget child, {
    required String unit,
  }) async {
    for (var width = 300.0; width >= 110; width -= 2) {
      await tester.pumpWidget(
        Directionality(
          textDirection: .ltr,
          child: Align(
            child: SizedBox(width: width, child: child),
          ),
        ),
      );
      final paragraph = tester.renderObject<RenderParagraph>(
        find.byType(RichText),
      );
      final start = paragraph.text.toPlainText().indexOf(unit);
      expect(start, isNonNegative);
      final tops = {
        for (final box in paragraph.getBoxesForSelection(
          TextSelection(baseOffset: start, extentOffset: start + unit.length),
        ))
          box.top,
      };
      if (tops.length > 1) return false;
    }
    return true;
  }

  testWidgets('a unit never breaks at its slash', (tester) async {
    expect(
      await staysWhole(tester, const Text(text), unit: 'km/h'),
      isFalse,
      reason: 'Otherwise there is nothing to prevent.',
    );
    expect(
      await staysWhole(tester, const UnitText(text), unit: 'km/\u2060h'),
      isTrue,
    );
  });

  testWidgets('a screen reader gets the plain text', (tester) async {
    await tester.pumpWidget(
      const Directionality(textDirection: .ltr, child: UnitText(text)),
    );
    expect(find.bySemanticsLabel(text), findsOneWidget);
  });
}
