import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';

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
    final heading = Semantics(
      headingLevel: 2,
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

/// A few short options side by side.
class const SettingsSegments<T extends Object>({
  required final String title,
  required final List<T> values,
  required final T selected,
  required final String Function(T value) label,
  required final ValueChanged<T> onChanged,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => Padding(
    padding: const .fromLTRB(16, 12, 16, 12),
    child: Column(
      crossAxisAlignment: .stretch,
      spacing: 8,
      children: [
        Text(title, style: Theme.of(context).textTheme.bodyLarge),
        Semantics(
          container: true,
          label: title,
          explicitChildNodes: true,
          child: isApple ? _cupertino(context) : _material(),
        ),
      ],
    ),
  );

  Widget _material() => SegmentedButton<T>(
    segments: [
      for (final value in values)
        ButtonSegment(value: value, label: Text(label(value))),
    ],
    selected: {selected},
    showSelectedIcon: false,
    expandedInsets: .zero,
    onSelectionChanged: (selection) => onChanged(selection.single),
  );

  Widget _cupertino(BuildContext context) => CupertinoSlidingSegmentedControl(
    groupValue: selected,
    children: {
      for (final value in values)
        value: Padding(
          padding: const .symmetric(vertical: 6),
          child: Text(
            label(value),
            textAlign: .center,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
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
    return ListTile(
      title: Text(title),
      subtitle: subtitle == null ? null : Text(subtitle!),
      // Not `leadingAndTrailingTextStyle`: that one is tiny.
      trailing: value == null && icon == null
          ? null
          : Row(
              mainAxisSize: .min,
              spacing: 6,
              children: [
                if (value case final value?)
                  Text(
                    value,
                    style: theme.textTheme.bodyMedium?.copyWith(color: quiet),
                  ),
                if (icon case final icon?) Icon(icon, size: 18, color: quiet),
              ],
            ),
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
