import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/app/theme/tempo_colors.dart';
import 'package:tempo_weather_app/core/ui/heading.dart';

/// Explains an empty or broken screen and offers the next step.
class const MessageView({
  required final IconData icon,
  required final String title,
  final String? message,
  final String? action,
  final VoidCallback? onAction,
  super.key,
}) extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = TempoColors.of(context);
    final text = Theme.of(context).textTheme;
    return Center(
      child: SingleChildScrollView(
        padding: const .all(32),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Column(
            mainAxisSize: .min,
            children: [
              Icon(icon, size: 40, color: colors.inkSecondary),
              const SizedBox(height: 16),
              Heading(
                level: 1,
                child: Text(
                  title,
                  textAlign: .center,
                  style: text.titleLarge?.copyWith(
                    color: colors.ink,
                    fontWeight: .w600,
                  ),
                ),
              ),
              if (message case final message?) ...[
                const SizedBox(height: 6),
                Text(
                  message,
                  textAlign: .center,
                  style: text.bodyMedium?.copyWith(color: colors.inkSecondary),
                ),
              ],
              if (action case final action?) ...[
                const SizedBox(height: 20),
                FilledButton(onPressed: onAction, child: Text(action)),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
