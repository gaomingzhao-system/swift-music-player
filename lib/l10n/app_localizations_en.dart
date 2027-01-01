// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Tempo Weather App';

  @override
  String get appName => 'Tempo';

  @override
  String get actionDone => 'Done';

  @override
  String get actionCancel => 'Cancel';

  @override
  String get actionClose => 'Close';

  @override
  String get actionEdit => 'Edit';

  @override
  String get actionDelete => 'Delete';

  @override
  String get actionUndo => 'Undo';

  @override
  String get actionRetry => 'Try again';

  @override
  String get actionRefresh => 'Refresh';

  @override
  String get actionSearch => 'Search';

  @override
  String get actionOpenSettings => 'Open settings';

  @override
  String get actionShowDetails => 'Show details';

  @override
  String get navPlaces => 'Places';

  @override
  String get navSettings => 'Settings';

  @override
  String get currentLocation => 'Current location';

  @override
  String get now => 'Now';

  @override
  String get today => 'Today';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String hourTomorrow(String time) {
    return '$time tomorrow';
  }

  @override
  String feelsLike(String temperature) {
    return 'Feels like $temperature';
  }

  @override
  String get feelsLikeHigh => 'Feels-like high';

  @override
  String get feelsLikeLow => 'Feels-like low';

  @override
  String highLow(String high, String low) {
    return 'H:$high L:$low';
  }

  @override
  String get high => 'High';

  @override
  String get low => 'Low';

  @override
  String highLowSpoken(String high, String low) {
    return 'High $high, low $low';
  }

  @override
  String chanceSpoken(String percent) {
    return '$percent chance of precipitation';
  }

  @override
  String condition(String condition) {
    String _temp0 = intl.Intl.selectLogic(condition, {
      'clear': 'Sunny',
      'mostlyClear': 'Mostly sunny',
      'partlyCloudy': 'Partly cloudy',
      'overcast': 'Overcast',
      'fog': 'Fog',
      'rimeFog': 'Freezing fog',
      'lightDrizzle': 'Light drizzle',
      'drizzle': 'Drizzle',
      'heavyDrizzle': 'Heavy drizzle',
      'lightFreezingDrizzle': 'Light freezing drizzle',
      'freezingDrizzle': 'Freezing drizzle',
      'lightRain': 'Light rain',
      'rain': 'Rain',
      'heavyRain': 'Heavy rain',
      'lightFreezingRain': 'Light freezing rain',
      'freezingRain': 'Freezing rain',
      'lightSnow': 'Light snow',
      'snow': 'Snow',
      'heavySnow': 'Heavy snow',
      'snowGrains': 'Snow grains',
      'lightShowers': 'Light showers',
      'showers': 'Showers',
      'heavyShowers': 'Heavy showers',
      'lightSnowShowers': 'Light snow showers',
      'snowShowers': 'Snow showers',
      'thunderstorm': 'Thunderstorm',
      'thunderstormWithHail': 'Thunderstorm with hail',
      'heavyThunderstorm': 'Heavy thunderstorm',
      'heavyThunderstormWithHail': 'Heavy thunderstorm with hail',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String get conditionClearNight => 'Clear';

  @override
  String get conditionMostlyClearNight => 'Mostly clear';

  @override
  String updatedAt(String time) {
    return 'Updated $time';
  }

  @override
  String updatedOnDay(String day, String time) {
    return 'Updated $day $time';
  }

  @override
  String get updatedJustNow => 'Updated just now';

  @override
  String updatedMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: 'Updated $minutes minutes ago',
      one: 'Updated 1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String updatedHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: 'Updated $hours hours ago',
      one: 'Updated 1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String updatedDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Updated $days days ago',
      one: 'Updated yesterday',
    );
    return '$_temp0';
  }

  @override
  String get updating => 'Updating…';

  @override
  String get failureUnreachable => 'Can’t reach the weather service';

  @override
  String get failureUnreachableHint => 'Check your internet connection.';

  @override
  String get failureRateLimited => 'Too many requests';

  @override
  String get failureRateLimitedHint =>
      'The free weather service has reached its limit. Try again later.';

  @override
  String get failureServer => 'The weather service has a problem';

  @override
  String get failureServerHint => 'It usually recovers within a few minutes.';

  @override
  String get failureMalformed => 'The answer can’t be read';

  @override
  String get failureMalformedHint =>
      'If you’re on a public Wi-Fi, you may have to sign in first.';

  @override
  String hourlyTitle(int hours) {
    return 'Next $hours hours';
  }

  @override
  String dailyTitle(int days) {
    return '$days-day forecast';
  }

  @override
  String get backToNow => 'Back to now';

  @override
  String hourSpoken(
    String time,
    String temperature,
    String condition,
    String chance,
  ) {
    return '$time: $temperature, $condition, $chance';
  }

  @override
  String get briefingTitle => 'Briefing';

  @override
  String get briefingSource => 'Written on this device';

  @override
  String get airQuality => 'Air quality';

  @override
  String get wind => 'Wind';

  @override
  String get precipitation => 'Precipitation';

  @override
  String get uvIndex => 'UV index';

  @override
  String get sunAndMoon => 'Sun & moon';

  @override
  String get cloudCover => 'Cloud cover';

  @override
  String get humidity => 'Humidity';

  @override
  String get dewPoint => 'Dew point';

  @override
  String get pressure => 'Pressure';

  @override
  String get visibility => 'Visibility';

  @override
  String get temperature => 'Temperature';

  @override
  String get windForce => 'Wind force';

  @override
  String get gustsStrongest => 'Strongest gusts';

  @override
  String get gusts => 'Gusts';

  @override
  String get direction => 'Direction';

  @override
  String get chanceOfPrecipitation => 'Chance of precipitation';

  @override
  String get aqiEuropean => 'European index';

  @override
  String get aqiUs => 'US index';

  @override
  String aqiEuropeanLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': 'Good',
      'fair': 'Fair',
      'moderate': 'Moderate',
      'poor': 'Poor',
      'veryPoor': 'Very poor',
      'extremelyPoor': 'Extremely poor',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String aqiUsLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': 'Good',
      'fair': 'Moderate',
      'moderate': 'Unhealthy for sensitive groups',
      'poor': 'Unhealthy',
      'veryPoor': 'Very unhealthy',
      'extremelyPoor': 'Hazardous',
      'other': 'Unknown',
    });
    return '$_temp0';
  }

  @override
  String aqiEuropeanAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': 'Enjoy your usual outdoor activities.',
      'fair': 'Enjoy your usual outdoor activities.',
      'moderate': 'Fine for most people. If you’re sensitive, take it easier when you notice symptoms.',
      'poor': 'Consider less intense activities outdoors if your eyes or throat feel sore.',
      'veryPoor': 'Consider less intense activities outdoors. If you’re sensitive, cut down on them.',
      'extremelyPoor':
          'Reduce activities outdoors. If you’re sensitive, avoid them.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String aqiUsAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': 'Enjoy your usual outdoor activities.',
      'fair': 'Fine for most people. If you’re very sensitive, keep activities outdoors shorter and easier.',
      'moderate': 'Fine for most people. If you’re sensitive, keep activities outdoors short and easy.',
      'poor': 'Cut down on long or intense activities outdoors. If you’re sensitive, avoid them.',
      'veryPoor': 'Avoid long or intense activities outdoors. If you’re sensitive, exercise indoors only.',
      'extremelyPoor':
          'Avoid all exercise outdoors. If you’re sensitive, stay indoors.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get pollutants => 'Pollutants';

  @override
  String pollutantName(String pollutant) {
    String _temp0 = intl.Intl.selectLogic(pollutant, {
      'pm25': 'Fine particles',
      'pm10': 'Coarse particles',
      'ozone': 'Ozone',
      'nitrogenDioxide': 'Nitrogen dioxide',
      'sulphurDioxide': 'Sulphur dioxide',
      'carbonMonoxide': 'Carbon monoxide',
      'dust': 'Desert dust',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get airQualityMissing => 'No air quality data for this place';

  @override
  String beaufort(String force) {
    String _temp0 = intl.Intl.selectLogic(force, {
      'f0': 'Calm',
      'f1': 'Light air',
      'f2': 'Light breeze',
      'f3': 'Gentle breeze',
      'f4': 'Moderate breeze',
      'f5': 'Fresh breeze',
      'f6': 'Strong breeze',
      'f7': 'Near gale',
      'f8': 'Gale',
      'f9': 'Strong gale',
      'f10': 'Storm',
      'f11': 'Violent storm',
      'f12': 'Hurricane force',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String compassPoint(String point) {
    String _temp0 = intl.Intl.selectLogic(point, {
      'n': 'N',
      'nne': 'NNE',
      'ne': 'NE',
      'ene': 'ENE',
      'e': 'E',
      'ese': 'ESE',
      'se': 'SE',
      'sse': 'SSE',
      's': 'S',
      'ssw': 'SSW',
      'sw': 'SW',
      'wsw': 'WSW',
      'w': 'W',
      'wnw': 'WNW',
      'nw': 'NW',
      'nnw': 'NNW',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String windFrom(String direction) {
    return 'From $direction';
  }

  @override
  String get rain => 'Rain';

  @override
  String get showers => 'Showers';

  @override
  String get snowfall => 'Snowfall';

  @override
  String get precipitationToday => 'Total for today';

  @override
  String get precipitationDry24h => 'None expected in the next 24 hours';

  @override
  String precipitationStartsAt(String time) {
    return 'Starts around $time';
  }

  @override
  String precipitationPossibleFrom(String time) {
    return 'Possible from around $time';
  }

  @override
  String precipitationEndsAt(String time) {
    return 'Ends around $time';
  }

  @override
  String get precipitationGoesOn => 'Continues for the next 24 hours';

  @override
  String precipitationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours wet hours',
      one: '1 wet hour',
      zero: 'No wet hours',
    );
    return '$_temp0';
  }

  @override
  String uvLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'low': 'Low',
      'moderate': 'Moderate',
      'high': 'High',
      'veryHigh': 'Very high',
      'extreme': 'Extreme',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String uvAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'low': 'No protection needed.',
      'moderate':
          'Seek shade around midday. Wear a shirt, sunscreen and a hat.',
      'high': 'Seek shade around midday. Wear a shirt, sunscreen and a hat.',
      'veryHigh': 'Avoid being outside around midday. Shirt, sunscreen and a hat are a must.',
      'extreme': 'Avoid being outside around midday. Shirt, sunscreen and a hat are a must.',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String uvPeak(String value, String time) {
    return 'Peaks at $value around $time';
  }

  @override
  String get uvClearSky => 'With a clear sky';

  @override
  String get uvHighest => 'Highest of the day';

  @override
  String get sunrise => 'Sunrise';

  @override
  String get sunset => 'Sunset';

  @override
  String get moonrise => 'Moonrise';

  @override
  String get moonset => 'Moonset';

  @override
  String get daylight => 'Daylight';

  @override
  String get sunshine => 'Sunshine';

  @override
  String sunriseAt(String time) {
    return 'Sunrise $time';
  }

  @override
  String sunsetAt(String time) {
    return 'Sunset $time';
  }

  @override
  String get polarDay => 'The sun doesn’t set today';

  @override
  String get polarNight => 'The sun doesn’t rise today';

  @override
  String moonPhase(String phase) {
    String _temp0 = intl.Intl.selectLogic(phase, {
      'newMoon': 'New moon',
      'waxingCrescent': 'Waxing crescent',
      'firstQuarter': 'First quarter',
      'waxingGibbous': 'Waxing gibbous',
      'fullMoon': 'Full moon',
      'waningGibbous': 'Waning gibbous',
      'lastQuarter': 'Last quarter',
      'waningCrescent': 'Waning crescent',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get moonPhaseLabel => 'Moon phase';

  @override
  String pressureTrend(String trend) {
    String _temp0 = intl.Intl.selectLogic(trend, {
      'rising': 'Rising',
      'falling': 'Falling',
      'steady': 'Steady',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get pressureAtSurface => 'At ground level';

  @override
  String visibilityLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'dense': 'Dense fog',
      'foggy': 'Foggy',
      'hazy': 'Hazy',
      'fair': 'Fair',
      'clear': 'Clear view',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String comfort(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'dry': 'Little moisture in the air',
      'pleasant': 'Pleasant',
      'humid': 'A little humid',
      'sticky': 'Humid',
      'oppressive': 'Oppressively humid',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String dewPointIs(String temperature) {
    return 'Dew point $temperature';
  }

  @override
  String get cloudLow => 'Low clouds';

  @override
  String get cloudMid => 'Mid-level clouds';

  @override
  String get cloudHigh => 'High clouds';

  @override
  String get cloudLowHint => 'Up to 3 km';

  @override
  String get cloudMidHint => '3 to 8 km';

  @override
  String get cloudHighHint => 'Above 8 km';

  @override
  String duration(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String get showTable => 'Show as table';

  @override
  String get showChart => 'Show as chart';

  @override
  String get tableTime => 'Time';

  @override
  String get searchHint => 'Search for a city';

  @override
  String get searchHintShort => 'City';

  @override
  String searchNoResults(String query) {
    return 'Nothing found for “$query”';
  }

  @override
  String get searchNoResultsHint =>
      'Check the spelling or try a bigger city nearby.';

  @override
  String get searchFailed => 'The search didn’t work';

  @override
  String get savedPlaces => 'Saved places';

  @override
  String get placeAdded => 'Added';

  @override
  String deletePlace(String place) {
    return 'Delete $place';
  }

  @override
  String placeDeleted(String place) {
    return '$place deleted';
  }

  @override
  String movePlace(String place) {
    return 'Reorder $place';
  }

  @override
  String get useMyLocation => 'Use my location';

  @override
  String get useMyLocationHint => 'Always shows the weather where you are';

  @override
  String get locating => 'Finding your location…';

  @override
  String get locationDenied => 'Location access is off';

  @override
  String get locationDeniedHint =>
      'Allow access to see the weather where you are, or search for a city instead.';

  @override
  String get locationDeniedForeverHint =>
      'You can allow it in the system settings, or search for a city instead.';

  @override
  String get locationTurnedOff => 'Location services are turned off';

  @override
  String get locationTurnedOffHint =>
      'Turn them on in the system settings, or search for a city instead.';

  @override
  String get locationUnavailable => 'Your location can’t be found';

  @override
  String get locationUnavailableHint =>
      'Try again later, or search for a city instead.';

  @override
  String get allowAccess => 'Allow access';

  @override
  String get stopUsingLocation => 'Stop using my location';

  @override
  String get welcomeTitle => 'Good to see you';

  @override
  String get welcomeBody => 'Where would you like to see the weather?';

  @override
  String get welcomePrivacy =>
      'No account, no tracking. To look up a forecast, only the coordinates of a place are sent to Open-Meteo, and your own location is rounded to about 1 km.';

  @override
  String get settingsUnits => 'Units';

  @override
  String get settingsUnitSystem => 'Measurement system';

  @override
  String unitSystem(String system) {
    String _temp0 = intl.Intl.selectLogic(system, {
      'metric': 'Metric',
      'imperial': 'Imperial',
      'custom': 'Custom',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsWindSpeed => 'Wind speed';

  @override
  String get settingsAppearance => 'Appearance';

  @override
  String get settingsTheme => 'Theme';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'system': 'System',
      'light': 'Light',
      'dark': 'Dark',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => 'Language';

  @override
  String get languageSystem => 'System';

  @override
  String get settingsUpdates => 'Updates';

  @override
  String get settingsRefresh => 'Refresh automatically';

  @override
  String get settingsRefreshHint => 'While the app is open';

  @override
  String refreshInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'quarterHour': 'Every 15 minutes',
      'halfHour': 'Every 30 minutes',
      'hour': 'Every hour',
      'manual': 'Off',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsStorage => 'Storage';

  @override
  String get clearCache => 'Clear saved forecasts';

  @override
  String get clearCacheHint => 'Your places and settings stay as they are.';

  @override
  String get clearCacheConfirm => 'Clear saved forecasts?';

  @override
  String get clearCacheConfirmHint =>
      'They are downloaded again the next time you’re online.';

  @override
  String get clearCacheAction => 'Clear';

  @override
  String get cacheCleared => 'Saved forecasts cleared';

  @override
  String get settingsAbout => 'About';

  @override
  String version(String version) {
    return 'Version $version';
  }

  @override
  String get attribution => 'Weather data by Open-Meteo.com';

  @override
  String get attributionHint =>
      'Licensed under CC BY 4.0. Forecasts, air quality and places come from national weather services, Copernicus and GeoNames.';

  @override
  String get openSourceLicences => 'Open-source licences';

  @override
  String get linkFailed => 'The link can’t be opened';

  @override
  String get menuView => 'View';

  @override
  String get menuPlaces => 'Places';

  @override
  String get menuSettings => 'Settings…';

  @override
  String get menuSearch => 'Search…';

  @override
  String get menuPreviousPlace => 'Previous place';

  @override
  String get menuNextPlace => 'Next place';

  @override
  String get menuWindow => 'Window';

  @override
  String insightRainStarts(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 expected from around $time.';
  }

  @override
  String insightRainPossible(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 possible from around $time.';
  }

  @override
  String insightRainEnds(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 should ease off around $time.';
  }

  @override
  String insightRainAllDay(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 on and off for the next 24 hours.';
  }

  @override
  String get insightDry => 'Dry for the next 24 hours.';

  @override
  String insightWarmer(String degrees) {
    return 'Tomorrow will be $degrees warmer.';
  }

  @override
  String insightColder(String degrees) {
    return 'Tomorrow will be $degrees colder.';
  }

  @override
  String get insightSameTomorrow => 'Tomorrow will feel much the same.';

  @override
  String insightGusts(String speed, String time) {
    return 'Gusts reach $speed around $time.';
  }

  @override
  String get insightIce => 'Watch out for icy roads.';

  @override
  String get insightFog => 'Fog makes it hard to see far.';

  @override
  String insightHeat(String temperature) {
    return 'It will feel like $temperature. Drink enough and stay in the shade.';
  }

  @override
  String insightCold(String temperature) {
    return 'It will feel like $temperature. Dress warmly.';
  }

  @override
  String insightUv(String value, String time) {
    return 'UV peaks at $value around $time.';
  }

  @override
  String insightAir(String level) {
    return 'Air quality is $level.';
  }

  @override
  String get carNoPlaces => 'Add a place on your phone first';

  @override
  String get carNoPlacesHint =>
      'Open Tempo and choose a city or use your location.';

  @override
  String get carNextHours => 'Next 3 hours';

  @override
  String carNext3h(String percent) {
    return '$percent in the next 3 hours';
  }

  @override
  String get carDry => 'No rain or snow expected';

  @override
  String carWetFrom(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 from around $time';
  }

  @override
  String carWetUntil(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 until around $time';
  }

  @override
  String carWetThroughout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': 'Rain',
      'snow': 'Snow',
      'storm': 'Thunderstorms',
      'ice': 'Freezing rain',
      'other': 'Rain',
    });
    return '$_temp0 throughout';
  }

  @override
  String get carDriving => 'Wind and visibility';

  @override
  String get carDrivingIce => 'Roads may be icy';

  @override
  String get carDrivingLowVisibility => 'Poor visibility';

  @override
  String get carDrivingGusts => 'Strong gusts';

  @override
  String get routeNotFound => 'There’s nothing here';

  @override
  String get routeNotFoundHint => 'The link may be out of date.';

  @override
  String get routeNotFoundAction => 'Go to the weather';
}
