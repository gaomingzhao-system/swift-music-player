import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/formatting/weather_format.dart';
import 'package:tempo_weather_app/core/ui/arrow_keys.dart';
import 'package:tempo_weather_app/core/ui/drag_scroll_behavior.dart';
import 'package:tempo_weather_app/core/ui/haptics.dart';

/// Days in a row, one of which is chosen.
class const DayPicker({
  required final List<DateTime> days,
  required final DateTime picked,
  required final ValueChanged<DateTime> onPick,

  /// The wall clock time at the place, to tell which day is today.
  required final DateTime now,
  required final WeatherFormat format,
  super.key,
}) extends StatefulWidget {
  @override
  State<DayPicker> createState() => _DayPickerState();
}

class _DayPickerState extends State<DayPicker> {
  final Map<DateTime, GlobalKey> _keys = {};

  void _pick(DateTime day) {
    if (day == widget.picked) return;
    Haptics.tick();
    widget.onPick(day);
  }

  void _move(int offset) {
    final next = widget.days.elementAtOrNull(
      (widget.days.indexOf(widget.picked) + offset).clamp(
        0,
        widget.days.length - 1,
      ),
    );
    if (next == null) return;
    _pick(next);
    if (_keys[next]?.currentContext case final context?) {
      Scrollable.ensureVisible(
        context,
        alignment: 0.5,
        duration: prefersReducedMotion(context) ? .zero : Durations.medium1,
      );
    }
  }

  @override
  Widget build(BuildContext context) => ArrowKeys(
    onMove: _move,
    label: widget.format.fullDate(widget.picked),
    child: ScrollConfiguration(
      behavior: const DragScrollBehavior(),
      child: SingleChildScrollView(
        scrollDirection: .horizontal,
        padding: const .symmetric(horizontal: 16, vertical: 4),
        child: Row(
          spacing: 6,
          children: [
            for (final day in widget.days)
              _Day(
                key: _keys.putIfAbsent(day, GlobalKey.new),
                day: day,
                isPicked: day == widget.picked,
                now: widget.now,
                format: widget.format,
                onTap: () => _pick(day),
              ),
          ],
        ),
      ),
    ),
  );
}

class const _Day({
  required final DateTime day,
  required final bool isPicked,
  required final DateTime now,
  required final WeatherFormat format,
  required final VoidCallback onTap,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    final surface = Theme.of(context).colorScheme.surface;
    final shape = RoundedSuperellipseBorder(borderRadius: .circular(14));
    final foreground = isPicked ? surface : colors.ink;
    return Semantics(
      button: true,
      selected: isPicked,
      label: format.fullDate(day),
      onTap: onTap,
      excludeSemantics: true,
      child: Material(
        color: isPicked ? colors.ink : colors.card,
        shape: shape,
        animationDuration: Durations.short3,
        child: InkWell(
          onTap: onTap,
          canRequestFocus: false,
          customBorder: shape,
          child: ConstrainedBox(
            constraints: const BoxConstraints(minWidth: 52, minHeight: 52),
            child: Padding(
              padding: const .symmetric(horizontal: 10, vertical: 6),
              child: Column(
                mainAxisAlignment: .center,
                children: [
                  Text(
                    format.weekday(day, now: now),
                    style: text.labelSmall?.copyWith(color: foreground),
                  ),
                  Text(
                    '${day.day}',
                    style: text.titleMedium?.copyWith(
                      color: foreground,
                      fontWeight: .w700,
                      fontFeatures: const [.tabularFigures()],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
