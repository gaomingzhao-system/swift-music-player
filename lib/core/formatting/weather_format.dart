import 'package:intl/intl.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';
import 'package:tempo_weather_app/l10n/app_localizations.dart';

/// A number and its unit, for layouts that set them apart.
typedef Quantity = ({String value, String unit});

extension QuantityX on Quantity {
  String get text => unit.isEmpty ? value : '$value $unit';
}

/// Turns metric values and wall clock times into what the user reads.
///
/// Every value goes in the way the forecast delivers it: degrees Celsius,
/// km/h, millimetres, hectopascals and metres.
class const WeatherFormat({
  required final UnitSet units,
  required final AppLocalizations l10n,

  /// Whether the user prefers 15:00 over 3 PM.
  required final bool use24HourClock,
}) {
  static const _points = [
    'n', 'nne', 'ne', 'ene', 'e', 'ese', 'se', 'sse', //
    's', 'ssw', 'sw', 'wsw', 'w', 'wnw', 'nw', 'nnw',
  ];

  String get _locale => l10n.localeName;

  /// `23°`. The scale goes without saying, as in every forecast.
  String temperature(double celsius) => '${degrees(celsius)}°';

  /// `23°C`, for the places where the scale matters.
  String temperatureWithScale(double celsius) =>
      '${degrees(celsius)}${units.temperature.symbol}';

  /// The whole degrees shown for [celsius].
  String degrees(double celsius) =>
      _number(units.temperature.fromCelsius(celsius), decimals: 0);

  /// The size of a difference between two temperatures.
  String temperatureDifference(double celsius) {
    final difference = switch (units.temperature) {
      .celsius => celsius,
      .fahrenheit => celsius * 9 / 5,
    };
    return '${_number(difference.abs(), decimals: 0)}°';
  }

  Quantity windSpeed(double kmh) {
    final speed = units.windSpeed.fromKmh(kmh);
    // Two metres per second are not the same as three, two km/h almost are.
    final precise = units.windSpeed == .ms && speed < 9.95;
    return (
      value: _number(speed, decimals: precise ? 1 : 0),
      unit: units.windSpeed.symbol,
    );
  }

  Quantity precipitation(double millimetres) {
    final amount = units.precipitation.fromMillimetres(millimetres);
    return (
      value: _number(
        amount,
        decimals: switch (units.precipitation) {
          .mm => amount < 9.95 ? 1 : 0,
          .inch => 2,
        },
      ),
      unit: units.precipitation.symbol,
    );
  }

  /// Takes the depth of fresh snow in centimetres.
  Quantity snowfall(double centimetres) {
    final depth = units.precipitation.fromCentimetres(centimetres);
    return (
      value: _number(depth, decimals: depth < 9.95 ? 1 : 0),
      unit: units.precipitation.snowSymbol,
    );
  }

  Quantity pressure(double hectopascals) => (
    value: _number(
      units.pressure.fromHectopascals(hectopascals),
      decimals: units.pressure == .inHg ? 2 : 0,
    ),
    unit: units.pressure.symbol,
  );

  Quantity distance(double metres) {
    final distance = units.distance.fromMetres(metres);
    return (
      value: _number(distance, decimals: distance < 9.95 ? 1 : 0),
      unit: units.distance.symbol,
    );
  }

  String percent(double percent) => '${_number(percent, decimals: 0)}%';

  /// The index the way it is reported: a whole number.
  String uvIndex(double value) => _number(value, decimals: 0);

  /// The nearest of the sixteen compass points, for example `NNE`.
  String compassPoint(double degrees) =>
      l10n.compassPoint(_points[(degrees / 22.5).round() % _points.length]);

  /// `3 PM`, `15:00` or `15時`.
  String hour(DateTime time) => switch (_locale) {
    'en' when use24HourClock => DateFormat.Hm(_locale).format(time),
    _ => DateFormat.j(_locale).format(time),
  };

  /// `3:05 PM` or `15:05`.
  String time(DateTime time) => use24HourClock
      ? DateFormat.Hm(_locale).format(time)
      : DateFormat.jm(_locale).format(time);

  /// `Wed` or `水`, unless it is today.
  String weekday(DateTime date, {required DateTime now}) =>
      _isSameDay(date, now) ? l10n.today : DateFormat.E(_locale).format(date);

  /// `Wednesday, December 30` or `12月30日水曜日`.
  String fullDate(DateTime date) => DateFormat.MMMMEEEEd(_locale).format(date);

  /// `8 h 21 min`.
  String duration(Duration duration) => duration.inHours == 0
      ? l10n.durationMinutes(duration.inMinutes)
      : l10n.duration(duration.inHours, duration.inMinutes.remainder(60));

  /// `Updated 5 minutes ago`.
  String updated(Duration ago) => switch (ago) {
    Duration(inMinutes: < 1) => l10n.updatedJustNow,
    Duration(inHours: < 1) => l10n.updatedMinutesAgo(ago.inMinutes),
    Duration(inDays: < 1) => l10n.updatedHoursAgo(ago.inHours),
    _ => l10n.updatedDaysAgo(ago.inDays),
  };

  String _number(double value, {required int decimals}) {
    final text = value.toStringAsFixed(decimals);
    // Rounding can leave a negative zero, and a real minus sign is as wide as
    // a digit and read aloud correctly.
    if (double.parse(text) == 0) return text.replaceFirst('-', '');
    return text.replaceFirst('-', '−');
  }

  static bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;
}
