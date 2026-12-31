import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/sky/sky_backdrop.dart';
import 'package:tempo_weather_app/features/weather/domain/metric.dart';

/// The part of a metric that flies from its tile to its page.
///
/// Whatever is inside keeps the size it was laid out for and is scaled as a
/// whole, so text does not wrap or jump on the way.
class const MetricHero({
  required final String placeId,
  required final Metric metric,
  required final Widget child,
  final AlignmentGeometry alignment = AlignmentDirectional.centerStart,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => HeroMode(
    enabled: !prefersReducedMotion(context),
    child: Hero(
      tag: (placeId, metric),
      // The page follows the finger when swiping back.
      transitionOnUserGestures: true,
      // On the way, it is above both pages and has to bring its own sky.
      child: Sky(
        palette: Sky.of(context),
        child: Material(
          type: .transparency,
          child: FittedBox(alignment: alignment, child: child),
        ),
      ),
    ),
  );
}
