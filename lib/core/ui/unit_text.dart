import 'package:flutter/widgets.dart';

/// Text with quantities in it, whose units stay in one piece.
///
/// A line may end after a slash, which tears "km/h" apart. An invisible joiner
/// prevents that. Screen readers get the text without it, so that they still
/// recognize the unit.
class const UnitText(
  final String text, {
  final TextStyle? style,
  final TextAlign? textAlign,
  super.key,
}) extends StatelessWidget {
  static const _joiner = '\u2060';

  @override
  Widget build(BuildContext context) => Text(
    text.replaceAll('/', '/$_joiner'),
    semanticsLabel: text,
    style: style,
    textAlign: textAlign,
  );
}
