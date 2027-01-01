import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/whole_words.dart';

/// A translucent surface on the sky.
class const TempoCard({
  required final Widget child,
  final EdgeInsetsGeometry padding = const .all(16),

  /// Makes the card a button.
  final VoidCallback? onTap,
  super.key,
}) extends StatelessWidget {
  static const radius = BorderRadius.all(.circular(24));

  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final content = Padding(padding: padding, child: child);
    return Material(
      color: colors.card,
      shape: RoundedSuperellipseBorder(
        borderRadius: radius,
        side: BorderSide(color: colors.cardBorder),
      ),
      clipBehavior: onTap == null ? .none : .antiAlias,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: colors.ink),
        child: onTap == null ? content : InkWell(onTap: onTap, child: content),
      ),
    );
  }
}

/// The title line at the top of a card.
class const CardHeader({
  required final IconData icon,
  required final String title,
  final Widget? trailing,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    return Row(
      children: [
        Icon(icon, size: 16, color: colors.inkSecondary),
        const SizedBox(width: 6),
        Expanded(
          child: Semantics(
            headingLevel: 2,
            child: WholeWords(
              child: Text(
                title,
                style: Theme.of(context).textTheme.labelLarge
                    ?.copyWith(color: colors.inkSecondary, fontWeight: .w600),
              ),
            ),
          ),
        ),
        ?trailing,
      ],
    );
  }
}
