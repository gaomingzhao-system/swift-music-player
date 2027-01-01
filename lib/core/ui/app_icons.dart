import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';
import 'package:tempo_weather_app/core/platform/platform_capabilities.dart';

/// Icons in the drawing style of the platform.
abstract final class AppIcons {
  static IconData get places =>
      isApple ? CupertinoIcons.list_bullet : Icons.format_list_bulleted_rounded;
  static IconData get settings =>
      isApple ? CupertinoIcons.gear_alt : Icons.settings_outlined;
  static IconData get search =>
      isApple ? CupertinoIcons.search : Icons.search_rounded;
  static IconData get refresh =>
      isApple ? CupertinoIcons.arrow_clockwise : Icons.refresh_rounded;
  static IconData get close =>
      isApple ? CupertinoIcons.xmark : Icons.close_rounded;
  static IconData get back =>
      isApple ? CupertinoIcons.chevron_back : Icons.arrow_back_rounded;
  static IconData get previous =>
      isApple ? CupertinoIcons.chevron_back : Icons.chevron_left_rounded;
  static IconData get next =>
      isApple ? CupertinoIcons.chevron_forward : Icons.chevron_right_rounded;
  static IconData get expand =>
      isApple ? CupertinoIcons.chevron_down : Icons.expand_more_rounded;
  static IconData get delete =>
      isApple ? CupertinoIcons.trash : Icons.delete_outline_rounded;
  static IconData get reorder =>
      isApple ? CupertinoIcons.line_horizontal_3 : Icons.drag_handle_rounded;
  static IconData get check =>
      isApple ? CupertinoIcons.checkmark : Icons.check_rounded;
  static IconData get add => isApple ? CupertinoIcons.add : Icons.add_rounded;
  static IconData get external => isApple
      ? CupertinoIcons.arrow_up_right_square
      : Icons.open_in_new_rounded;

  static IconData get device =>
      isApple ? CupertinoIcons.location_fill : Icons.near_me_rounded;
  static IconData get deviceOff =>
      isApple ? CupertinoIcons.location_slash : Icons.location_off_outlined;
  static IconData get offline =>
      isApple ? CupertinoIcons.wifi_slash : Icons.cloud_off_rounded;
  static IconData get problem => isApple
      ? CupertinoIcons.exclamationmark_circle
      : Icons.error_outline_rounded;

  static IconData get briefing =>
      isApple ? CupertinoIcons.sparkles : Icons.auto_awesome_outlined;
  static IconData get hourly =>
      isApple ? CupertinoIcons.clock : Icons.schedule_rounded;
  static IconData get daily =>
      isApple ? CupertinoIcons.calendar : Icons.calendar_month_outlined;
  static IconData get airQuality =>
      isApple ? CupertinoIcons.circle_grid_hex : Icons.blur_on_rounded;
  static IconData get wind => isApple ? CupertinoIcons.wind : Icons.air_rounded;
  static IconData get precipitation =>
      isApple ? CupertinoIcons.drop : Icons.water_drop_outlined;
  static IconData get uv =>
      isApple ? CupertinoIcons.sun_max : Icons.wb_sunny_outlined;
  static IconData get sun =>
      isApple ? CupertinoIcons.sunrise : Icons.wb_twilight_rounded;
  static IconData get moon =>
      isApple ? CupertinoIcons.moon : Icons.nightlight_outlined;
  static IconData get temperature =>
      isApple ? CupertinoIcons.thermometer : Icons.thermostat_rounded;
  static IconData get humidity =>
      isApple ? CupertinoIcons.drop_triangle : Icons.water_outlined;
  static IconData get pressure =>
      isApple ? CupertinoIcons.gauge : Icons.speed_rounded;
  static IconData get visibility =>
      isApple ? CupertinoIcons.eye : Icons.visibility_outlined;
  static IconData get clouds =>
      isApple ? CupertinoIcons.cloud : Icons.cloud_outlined;

  static IconData get table =>
      isApple ? CupertinoIcons.table : Icons.table_rows_outlined;
  static IconData get chart =>
      isApple ? CupertinoIcons.graph_square : Icons.show_chart_rounded;
}
