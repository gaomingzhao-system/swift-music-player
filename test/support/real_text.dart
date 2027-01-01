import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

/// Gives the text in tests its real width. By default every letter is a square.
Future<void> loadRoboto(WidgetTester tester) => tester.runAsync(() async {
  final folder =
      '${Platform.environment['FLUTTER_ROOT']}'
      '/bin/cache/artifacts/material_fonts';
  for (final family in [
    'Roboto',
    'CupertinoSystemDisplay',
    'CupertinoSystemText',
    'Segoe UI',
  ]) {
    final loader = FontLoader(family);
    for (final weight in ['Light', 'Regular', 'Medium', 'Bold']) {
      final bytes = File('$folder/Roboto-$weight.ttf').readAsBytesSync();
      loader.addFont(Future.syncValue(ByteData.sublistView(bytes)));
    }
    await loader.load();
  }
});

/// The texts on the screen that are cut off, squeezed, or broken inside a word.
List<String> unreadableTexts(WidgetTester tester) => [
  for (final paragraph in tester.renderObjectList<RenderParagraph>(
    find.byType(RichText),
  ))
    if (_problemOf(paragraph) case final problem?)
      '${paragraph.text.toPlainText()}: $problem',
];

String? _problemOf(RenderParagraph paragraph) {
  final text = paragraph.text.toPlainText();
  if (text.isEmpty) return null;
  if (paragraph.didExceedMaxLines) return 'cut off';
  final painter = TextPainter(
    text: paragraph.text,
    textDirection: .ltr,
    textScaler: paragraph.textScaler,
  )..layout(maxWidth: math.max(0, paragraph.size.width + 0.5));
  final longestWord = painter.minIntrinsicWidth;
  final height = painter.height;
  painter.dispose();
  if (height > paragraph.size.height + 1) return 'squeezed';
  if (longestWord > paragraph.size.width + 0.5) return 'broken inside a word';
  return null;
}
