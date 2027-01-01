import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/weather/domain/weather_report.dart';
import 'package:tempo_weather_app/features/weather/presentation/dashboard/hour_strip.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_moment_provider.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The next two days, hour by hour. A tap shows an hour at the top of the page.
class const HourlyCard({
  required final Place place,
  required final WeatherReport report,
  required final DateTime now,
  super.key,
}) extends ConsumerStatefulWidget {
  @override
  ConsumerState<HourlyCard> createState() => _HourlyCardState();
}

class _HourlyCardState extends ConsumerState<HourlyCard> {
  final ScrollController _scroll = .new();

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  void _page(int direction) {
    final position = _scroll.position;
    _scroll.animateTo(
      (position.pixels + direction * position.viewportDimension * 0.8).clamp(
        0,
        position.maxScrollExtent,
      ),
      duration: prefersReducedMotion(context)
          ? const Duration(milliseconds: 1)
          : Durations.long1,
      curve: Easing.emphasizedDecelerate,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pickedHour = pickedHourProvider(widget.place);
    final hours = widget.report.hoursFrom(widget.now, count: 48);
    return TempoCard(
      padding: const .symmetric(vertical: 14),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Padding(
            padding: const .symmetric(horizontal: 16),
            child: CardHeader(
              icon: AppIcons.hourly,
              title: AppLocalizations.of(context).hourlyTitle(hours.length),
              trailing: isDesktop
                  ? _PageButtons(scroll: _scroll, onPage: _page)
                  : null,
            ),
          ),
          const SizedBox(height: 4),
          HourStrip(
            hours: hours,
            now: widget.now,
            current: widget.report.conditionsAt(widget.now),
            controller: _scroll,
            picked: ref.watch(pickedHour),
            onPick: ref.read(pickedHour.notifier).pick,
          ),
        ],
      ),
    );
  }
}

/// Moves through the strip with a mouse that has no horizontal wheel.
class const _PageButtons({
  required final ScrollController scroll,
  required final ValueChanged<int> onPage,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ExcludeFocus(
      child: ListenableBuilder(
        listenable: scroll,
        builder: (context, _) {
          // Before the first layout there is no position to ask.
          final position = scroll.hasClients ? scroll.position : null;
          final hasContent = position?.hasContentDimensions ?? false;
          final atStart = !hasContent || position!.pixels <= 0;
          final atEnd =
              hasContent && position!.pixels >= position.maxScrollExtent;
          return Row(
            children: [
              _button(context, AppIcons.previous, atStart ? null : -1),
              _button(context, AppIcons.next, atEnd ? null : 1),
            ],
          );
        },
      ),
    ),
  );

  Widget _button(BuildContext context, IconData icon, int? direction) =>
      IconButton(
        onPressed: direction == null ? null : () => onPage(direction),
        icon: Icon(icon),
        iconSize: 18,
        color: TempoColors.of(context).inkSecondary,
        constraints: const BoxConstraints.tightFor(width: 28, height: 28),
        padding: .zero,
      );
}
