import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/refresh.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/platform/clock.dart';
import 'package:tempo_weather_app/core/ui/app_icons.dart';
import 'package:tempo_weather_app/core/ui/failure_text.dart';
import 'package:tempo_weather_app/features/locations/domain/place.dart';
import 'package:tempo_weather_app/features/settings/presentation/locale_provider.dart';
import 'package:tempo_weather_app/features/weather/presentation/weather_notifier.dart';

/// Says how old the forecast is, and whether something keeps it from renewal.
class const DataStatus({required final Place place, super.key})
    extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weather = ref.watch(weatherProvider(place));
    final format = ref.watch(weatherFormatProvider);
    final now = ref.watch(currentMinuteProvider);
    final fetchedAt = weather.value?.fetchedAt;
    if (fetchedAt == null) return const SizedBox.shrink();

    final l10n = format.l10n;
    final colors = TempoColors.of(context);
    final style = Theme.of(context).textTheme.bodySmall;
    final age = format.updated(now.difference(fetchedAt));

    if (weather.isLoading) {
      return Text(
        l10n.updating,
        style: style?.copyWith(color: colors.inkSecondary),
      );
    }
    if (weather.error case final error?) {
      final warning = style?.copyWith(color: colors.caution);
      final title = failureText(error, l10n).$1;
      return MergeSemantics(
        child: Semantics(
          liveRegion: true,
          button: true,
          child: InkWell(
            borderRadius: .circular(8),
            onTap: () => unawaited(ref.refreshWeather()),
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: kMinInteractiveDimension,
              ),
              child: Row(
                mainAxisSize: .min,
                children: [
                  Icon(AppIcons.offline, size: 16, color: colors.caution),
                  const SizedBox(width: 6),
                  Flexible(
                    // Breaks between the parts before it breaks inside one.
                    child: Wrap(
                      spacing: 4,
                      children: [
                        Text('$title ·', semanticsLabel: title, style: warning),
                        Text('$age ·', semanticsLabel: age, style: warning),
                        Text(
                          l10n.actionRetry,
                          style: warning?.copyWith(fontWeight: .w700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    return Text(age, style: style?.copyWith(color: colors.inkSecondary));
  }
}
