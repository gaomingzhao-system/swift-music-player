import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:tempo_weather_app/core/formatting/units.dart';
import 'package:tempo_weather_app/features/settings/domain/app_settings.dart';

void main() {
  test('start with the units people in the region are used to', () {
    expect(AppSettings.forRegion('US').units, UnitSet.imperial);
    expect(AppSettings.forRegion('DE').units, UnitSet.metric);
    expect(AppSettings.forRegion(null).units, UnitSet.metric);
    expect(AppSettings.forRegion('JP').units.windSpeed, WindSpeedUnit.ms);
    expect(AppSettings.forRegion('GB').units.distance, DistanceUnit.mi);
    expect(
      AppSettings.forRegion('GB').units.temperature,
      TemperatureUnit.celsius,
    );
  });

  test('custom units apply only while they are chosen', () {
    const units = UnitSet(pressure: .inHg);
    const settings = AppSettings(unitSystem: .custom, customUnits: units);
    expect(settings.units, units);
    expect(settings.copyWith(unitSystem: .metric).units, UnitSet.metric);
  });

  test('pick the first system language that is translated', () {
    const german = Locale('de', 'DE');
    const japanese = Locale('ja', 'JP');
    const settings = AppSettings();
    expect(settings.resolveLocale([german, japanese]), const Locale('ja'));
    expect(settings.resolveLocale([german]), const Locale('en'));
    expect(settings.resolveLocale([]), const Locale('en'));
    expect(
      settings.copyWith(language: .english).resolveLocale([japanese]),
      const Locale('en'),
    );
  });

  test('survive being stored', () {
    const settings = AppSettings(
      unitSystem: .custom,
      customUnits: UnitSet(windSpeed: .kn),
      themeMode: .dark,
      language: .japanese,
      refreshInterval: .manual,
    );
    expect(AppSettings.fromJson(settings.toJson()), settings);
    expect(AppSettings.fromJson(const {}), const AppSettings());
  });
}
