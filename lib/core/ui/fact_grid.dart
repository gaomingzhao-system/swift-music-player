import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/unit_text.dart';

/// A labelled value.
typedef Fact = ({IconData icon, String label, String value});

/// Labelled values in as many columns as fit.
class const FactGrid({required final List<Fact> facts, super.key})
    extends StatelessWidget {
  static const _gap = 16.0;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final scale = MediaQuery.textScalerOf(context).scale(16) / 16;
      final columns = (constraints.maxWidth ~/ (150 * scale)).clamp(1, 4);
      final width =
          (constraints.maxWidth - _gap * (columns - 1)) / columns - 0.01;
      return Wrap(
        spacing: _gap,
        runSpacing: 14,
        children: [
          for (final fact in facts)
            SizedBox(
              width: width,
              child: _FactView(fact: fact),
            ),
        ],
      );
    },
  );
}

class const _FactView({required final Fact fact}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    return MergeSemantics(
      child: Row(
        crossAxisAlignment: .start,
        spacing: 8,
        children: [
          Padding(
            padding: const .only(top: 1),
            child: Icon(fact.icon, size: 16, color: colors.inkSecondary),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  fact.label,
                  style: text.bodySmall?.copyWith(color: colors.inkSecondary),
                ),
                UnitText(
                  fact.value,
                  style: text.bodyMedium?.copyWith(
                    color: colors.ink,
                    fontWeight: .w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
