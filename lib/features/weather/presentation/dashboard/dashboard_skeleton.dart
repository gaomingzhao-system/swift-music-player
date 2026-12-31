import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Easing;
import 'package:tempo_weather_app/app/theme/motion.dart';
import 'package:tempo_weather_app/core/ui/tempo_card.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// The outline of a forecast that is on its way.
class const DashboardSkeleton({super.key}) extends StatefulWidget {
  @override
  State<DashboardSkeleton> createState() => _DashboardSkeletonState();
}

class _DashboardSkeletonState extends State<DashboardSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = .new(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (prefersReducedMotion(context)) {
      _pulse
        ..stop()
        ..value = 1;
    } else if (!_pulse.isAnimating) {
      _pulse.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Semantics(
    label: AppLocalizations.of(context).updating,
    liveRegion: true,
    child: FadeTransition(
      opacity: _pulse.drive(
        Tween<double>(
          begin: 0.45,
          end: 1,
        ).chain(CurveTween(curve: Easing.standard)),
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          padding: const .all(16),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1180),
              child: const Column(
                spacing: 12,
                children: [
                  SizedBox(height: 236),
                  _Block(height: 104),
                  _Block(height: 214),
                  _Block(height: 640),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class const _Block({required final double height}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) => TempoCard(
    padding: .zero,
    child: SizedBox(width: .infinity, height: height),
  );
}
