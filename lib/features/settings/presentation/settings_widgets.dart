import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/beside_or_below.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';

/// A titled group of settings in the style of the platform.
class const SettingsSection({
  required final String title,
  required final List<Widget> children,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Raised above the sheet, in the light as well as in the dark.
    final color = theme.brightness == .dark
        ? theme.colorScheme.surfaceContainerHigh
        : theme.colorScheme.surfaceContainerLowest;
    final heading = Heading(
      level: 2,
      child: Text(
        title,
        style: theme.textTheme.titleSmall?.copyWith(
          color: theme.colorScheme.onSurfaceVariant,
        ),
      ),
    );
    if (isApple) {
      return CupertinoListSection.insetGrouped(
        header: heading,
        hasLeading: false,
        backgroundColor: Colors.transparent,
        decoration: BoxDecoration(color: color),
        separatorColor: theme.colorScheme.outlineVariant,
        children: [
          // The section paints a background, and ink has to go on top of it.
          for (final child in children)
            Material(type: .transparency, child: child),
        ],
      );
    }
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(padding: const .fromLTRB(20, 20, 20, 6), child: heading),
        Padding(
          padding: const .symmetric(horizontal: 12),
          child: Material(
            color: color,
            shape: const RoundedSuperellipseBorder(
              borderRadius: .all(.circular(20)),
            ),
            clipBehavior: .antiAlias,
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                for (final (i, child) in children.indexed) ...[
                  if (i > 0) const Divider(indent: 16),
                  child,
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// A few short options side by side, or below each other if their names don't
/// fit into the segments.
class const SettingsSegments<T extends Object>({
  required final String title,
  required final List<T> values,
  required final T selected,
  required final String Function(T value) label,
  required final ValueChanged<T> onChanged,
  super.key,
}) extends StatelessWidget {
  /// The least room between a name and the edges of its segment. The control
  /// of iOS adds padding of its own, and lines between the segments.
  static double get _segmentPadding => isApple ? 24 : 16;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(16, 12, 16, 12),
    child: Column(
      crossAxisAlignment: .stretch,
      spacing: 8,
      children: [
        // The group below has it as its name.
        ExcludeSemantics(
          child: WholeWords(
            child: Text(title, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ),
        Semantics(
          container: true,
          label: title,
          explicitChildNodes: true,
          child: LayoutBuilder(
            builder: (context, constraints) =>
                !_fits(context, constraints.maxWidth / values.length)
                ? _list()
                : isApple
                ? _cupertino(context)
                : _material(context),
          ),
        ),
      ],
    ),
  );

  TextStyle _style(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return isApple ? text.bodyMedium! : text.labelLarge!;
  }

  bool _fits(BuildContext context, double segmentWidth) => values.every(
    (value) =>
        widthOfText(context, label(value), _style(context)) + _segmentPadding <=
        segmentWidth,
  );

  Widget _list() => RadioGroup<T>(
    groupValue: selected,
    onChanged: (value) {
      if (value != null) onChanged(value);
    },
    child: Column(
      crossAxisAlignment: .stretch,
      children: [
        for (final value in values)
          RadioListTile.adaptive(
            value: value,
            contentPadding: .zero,
            useCupertinoCheckmarkStyle: true,
            title: Text(label(value)),
          ),
      ],
    ),
  );

  Widget _material(BuildContext context) => SegmentedButton<T>(
    segments: [
      for (final value in values)
        ButtonSegment(value: value, label: Text(label(value))),
    ],
    selected: {selected},
    showSelectedIcon: false,
    expandedInsets: .zero,
    style: ButtonStyle(textStyle: WidgetStatePropertyAll(_style(context))),
    onSelectionChanged: (selection) => onChanged(selection.single),
  );

  Widget _cupertino(BuildContext context) => CupertinoSlidingSegmentedControl(
    groupValue: selected,
    children: {
      for (final value in values)
        value: Padding(
          padding: const .symmetric(vertical: 6),
          child: Text(label(value), textAlign: .center, style: _style(context)),
        ),
    },
    onValueChanged: (value) {
      if (value != null) onChanged(value);
    },
  );
}

/// One of several longer options, chosen from a menu.
class const SettingsMenu<T extends Object>({
  required final String title,
  required final List<T> values,
  required final T selected,
  required final String Function(T value) label,
  required final ValueChanged<T> onChanged,
  final String? subtitle,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final check = Icon(AppIcons.check, size: 18);
    Widget row(BuildContext context, MenuController menu, Widget? _) =>
        SettingsRow(
          title: title,
          subtitle: subtitle,
          value: label(selected),
          onTap: () => menu.isOpen ? menu.close() : menu.open(),
        );
    if (isApple) {
      return CupertinoMenuAnchor(
        menuChildren: [
          for (final value in values)
            CupertinoMenuItem(
              leading: value == selected ? check : null,
              onPressed: () => onChanged(value),
              child: Text(label(value)),
            ),
        ],
        builder: row,
      );
    }
    return MenuAnchor(
      menuChildren: [
        for (final value in values)
          MenuItemButton(
            leadingIcon: value == selected ? check : const SizedBox(width: 18),
            onPressed: () => onChanged(value),
            child: Text(label(value)),
          ),
      ],
      builder: row,
    );
  }
}

/// A line that leads somewhere, does something, or only shows a value.
class const SettingsRow({
  required final String title,
  final String? subtitle,
  final String? value,
  final IconData? icon,
  final VoidCallback? onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final quiet = theme.colorScheme.onSurfaceVariant;
    final arrow = icon == null ? null : Icon(icon, size: 18, color: quiet);
    final value = this.value;
    if (value == null) {
      return ListTile(
        title: WholeWords(child: Text(title)),
        subtitle: subtitle == null ? null : Text(subtitle!),
        trailing: arrow,
        onTap: onTap,
      );
    }
    // The end of a `ListTile` takes what it needs, even if nothing is left for
    // the title. So the value is a part of the title.
    return ListTile(
      minTileHeight:
          (subtitle == null ? 56 : 72) +
          theme.visualDensity.baseSizeAdjustment.dy,
      title: BesideOrBelow(
        start: Column(
          crossAxisAlignment: .start,
          children: [
            WholeWords(child: Text(title)),
            if (subtitle case final subtitle?)
              Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(color: quiet),
              ),
          ],
        ),
        end: Text(
          value,
          style: theme.textTheme.bodyMedium?.copyWith(color: quiet),
        ),
      ),
      trailing: arrow,
      onTap: onTap,
    );
  }
}

/// A button for `AlertDialog.adaptive`.
Widget adaptiveDialogAction(
  BuildContext context, {
  required String label,
  required VoidCallback onPressed,
  bool isDestructive = false,
}) {
  if (isApple) {
    return CupertinoDialogAction(
      onPressed: onPressed,
      isDestructiveAction: isDestructive,
      child: Text(label),
    );
  }
  return TextButton(
    onPressed: onPressed,
    style: isDestructive
        ? TextButton.styleFrom(
            foregroundColor: Theme.of(context).colorScheme.error,
          )
        : null,
    child: Text(label),
  );
}
