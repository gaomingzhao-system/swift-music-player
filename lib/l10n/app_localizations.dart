import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ja.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ja'),
  ];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'Tempo Weather App'**
  String get appTitle;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get appName;

  /// No description provided for @actionDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get actionDone;

  /// No description provided for @actionCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get actionCancel;

  /// No description provided for @actionClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get actionClose;

  /// No description provided for @actionEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get actionEdit;

  /// No description provided for @actionDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get actionDelete;

  /// No description provided for @actionUndo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get actionUndo;

  /// No description provided for @actionRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get actionRetry;

  /// No description provided for @actionRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get actionRefresh;

  /// No description provided for @actionSearch.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get actionSearch;

  /// No description provided for @actionOpenSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get actionOpenSettings;

  /// No description provided for @actionShowDetails.
  ///
  /// In en, this message translates to:
  /// **'Show details'**
  String get actionShowDetails;

  /// No description provided for @navPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get navPlaces;

  /// No description provided for @navSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get navSettings;

  /// No description provided for @currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get currentLocation;

  /// No description provided for @now.
  ///
  /// In en, this message translates to:
  /// **'Now'**
  String get now;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @tomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get tomorrow;

  /// No description provided for @hourTomorrow.
  ///
  /// In en, this message translates to:
  /// **'{time} tomorrow'**
  String hourTomorrow(String time);

  /// No description provided for @feelsLike.
  ///
  /// In en, this message translates to:
  /// **'Feels like {temperature}'**
  String feelsLike(String temperature);

  /// No description provided for @feelsLikeHigh.
  ///
  /// In en, this message translates to:
  /// **'Feels-like high'**
  String get feelsLikeHigh;

  /// No description provided for @feelsLikeLow.
  ///
  /// In en, this message translates to:
  /// **'Feels-like low'**
  String get feelsLikeLow;

  /// Today's highest and lowest temperature, very short.
  ///
  /// In en, this message translates to:
  /// **'H:{high} L:{low}'**
  String highLow(String high, String low);

  /// No description provided for @high.
  ///
  /// In en, this message translates to:
  /// **'High'**
  String get high;

  /// No description provided for @low.
  ///
  /// In en, this message translates to:
  /// **'Low'**
  String get low;

  /// Read aloud instead of highLow.
  ///
  /// In en, this message translates to:
  /// **'High {high}, low {low}'**
  String highLowSpoken(String high, String low);

  /// No description provided for @chanceSpoken.
  ///
  /// In en, this message translates to:
  /// **'{percent} chance of precipitation'**
  String chanceSpoken(String percent);

  /// The name of a WeatherCondition.
  ///
  /// In en, this message translates to:
  /// **'{condition, select, clear{Sunny} mostlyClear{Mostly sunny} partlyCloudy{Partly cloudy} overcast{Overcast} fog{Fog} rimeFog{Freezing fog} lightDrizzle{Light drizzle} drizzle{Drizzle} heavyDrizzle{Heavy drizzle} lightFreezingDrizzle{Light freezing drizzle} freezingDrizzle{Freezing drizzle} lightRain{Light rain} rain{Rain} heavyRain{Heavy rain} lightFreezingRain{Light freezing rain} freezingRain{Freezing rain} lightSnow{Light snow} snow{Snow} heavySnow{Heavy snow} snowGrains{Snow grains} lightShowers{Light showers} showers{Showers} heavyShowers{Heavy showers} lightSnowShowers{Light snow showers} snowShowers{Snow showers} thunderstorm{Thunderstorm} thunderstormWithHail{Thunderstorm with hail} heavyThunderstorm{Heavy thunderstorm} heavyThunderstormWithHail{Heavy thunderstorm with hail} other{Unknown}}'**
  String condition(String condition);

  /// No description provided for @conditionClearNight.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get conditionClearNight;

  /// No description provided for @conditionMostlyClearNight.
  ///
  /// In en, this message translates to:
  /// **'Mostly clear'**
  String get conditionMostlyClearNight;

  /// On widgets, which cannot count the minutes.
  ///
  /// In en, this message translates to:
  /// **'Updated {time}'**
  String updatedAt(String time);

  /// On widgets, once the day of the update is over. The day is short, like Thu or 木.
  ///
  /// In en, this message translates to:
  /// **'Updated {day} {time}'**
  String updatedOnDay(String day, String time);

  /// No description provided for @updatedJustNow.
  ///
  /// In en, this message translates to:
  /// **'Updated just now'**
  String get updatedJustNow;

  /// No description provided for @updatedMinutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{minutes, plural, =1{Updated 1 minute ago} other{Updated {minutes} minutes ago}}'**
  String updatedMinutesAgo(int minutes);

  /// No description provided for @updatedHoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =1{Updated 1 hour ago} other{Updated {hours} hours ago}}'**
  String updatedHoursAgo(int hours);

  /// No description provided for @updatedDaysAgo.
  ///
  /// In en, this message translates to:
  /// **'{days, plural, =1{Updated yesterday} other{Updated {days} days ago}}'**
  String updatedDaysAgo(int days);

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get updating;

  /// No description provided for @failureUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Can’t reach the weather service'**
  String get failureUnreachable;

  /// No description provided for @failureUnreachableHint.
  ///
  /// In en, this message translates to:
  /// **'Check your internet connection.'**
  String get failureUnreachableHint;

  /// No description provided for @failureRateLimited.
  ///
  /// In en, this message translates to:
  /// **'Too many requests'**
  String get failureRateLimited;

  /// No description provided for @failureRateLimitedHint.
  ///
  /// In en, this message translates to:
  /// **'The free weather service has reached its limit. Try again later.'**
  String get failureRateLimitedHint;

  /// No description provided for @failureServer.
  ///
  /// In en, this message translates to:
  /// **'The weather service has a problem'**
  String get failureServer;

  /// No description provided for @failureServerHint.
  ///
  /// In en, this message translates to:
  /// **'It usually recovers within a few minutes.'**
  String get failureServerHint;

  /// No description provided for @failureMalformed.
  ///
  /// In en, this message translates to:
  /// **'The answer can’t be read'**
  String get failureMalformed;

  /// No description provided for @failureMalformedHint.
  ///
  /// In en, this message translates to:
  /// **'If you’re on a public Wi-Fi, you may have to sign in first.'**
  String get failureMalformedHint;

  /// No description provided for @hourlyTitle.
  ///
  /// In en, this message translates to:
  /// **'Next {hours} hours'**
  String hourlyTitle(int hours);

  /// No description provided for @dailyTitle.
  ///
  /// In en, this message translates to:
  /// **'{days}-day forecast'**
  String dailyTitle(int days);

  /// No description provided for @backToNow.
  ///
  /// In en, this message translates to:
  /// **'Back to now'**
  String get backToNow;

  /// Read aloud for one hour of the forecast.
  ///
  /// In en, this message translates to:
  /// **'{time}: {temperature}, {condition}, {chance}'**
  String hourSpoken(
    String time,
    String temperature,
    String condition,
    String chance,
  );

  /// No description provided for @briefingTitle.
  ///
  /// In en, this message translates to:
  /// **'Briefing'**
  String get briefingTitle;

  /// No description provided for @briefingSource.
  ///
  /// In en, this message translates to:
  /// **'Written on this device'**
  String get briefingSource;

  /// No description provided for @airQuality.
  ///
  /// In en, this message translates to:
  /// **'Air quality'**
  String get airQuality;

  /// No description provided for @wind.
  ///
  /// In en, this message translates to:
  /// **'Wind'**
  String get wind;

  /// No description provided for @precipitation.
  ///
  /// In en, this message translates to:
  /// **'Precipitation'**
  String get precipitation;

  /// No description provided for @uvIndex.
  ///
  /// In en, this message translates to:
  /// **'UV index'**
  String get uvIndex;

  /// No description provided for @sunAndMoon.
  ///
  /// In en, this message translates to:
  /// **'Sun & moon'**
  String get sunAndMoon;

  /// No description provided for @cloudCover.
  ///
  /// In en, this message translates to:
  /// **'Cloud cover'**
  String get cloudCover;

  /// No description provided for @humidity.
  ///
  /// In en, this message translates to:
  /// **'Humidity'**
  String get humidity;

  /// No description provided for @dewPoint.
  ///
  /// In en, this message translates to:
  /// **'Dew point'**
  String get dewPoint;

  /// No description provided for @pressure.
  ///
  /// In en, this message translates to:
  /// **'Pressure'**
  String get pressure;

  /// No description provided for @visibility.
  ///
  /// In en, this message translates to:
  /// **'Visibility'**
  String get visibility;

  /// No description provided for @temperature.
  ///
  /// In en, this message translates to:
  /// **'Temperature'**
  String get temperature;

  /// No description provided for @windForce.
  ///
  /// In en, this message translates to:
  /// **'Wind force'**
  String get windForce;

  /// No description provided for @gustsStrongest.
  ///
  /// In en, this message translates to:
  /// **'Strongest gusts'**
  String get gustsStrongest;

  /// No description provided for @gusts.
  ///
  /// In en, this message translates to:
  /// **'Gusts'**
  String get gusts;

  /// No description provided for @direction.
  ///
  /// In en, this message translates to:
  /// **'Direction'**
  String get direction;

  /// No description provided for @chanceOfPrecipitation.
  ///
  /// In en, this message translates to:
  /// **'Chance of precipitation'**
  String get chanceOfPrecipitation;

  /// No description provided for @aqiEuropean.
  ///
  /// In en, this message translates to:
  /// **'European index'**
  String get aqiEuropean;

  /// No description provided for @aqiUs.
  ///
  /// In en, this message translates to:
  /// **'US index'**
  String get aqiUs;

  /// No description provided for @aqiEuropeanLevel.
  ///
  /// In en, this message translates to:
  /// **'{level, select, good{Good} fair{Fair} moderate{Moderate} poor{Poor} veryPoor{Very poor} extremelyPoor{Extremely poor} other{Unknown}}'**
  String aqiEuropeanLevel(String level);

  /// No description provided for @aqiUsLevel.
  ///
  /// In en, this message translates to:
  /// **'{level, select, good{Good} fair{Moderate} moderate{Unhealthy for sensitive groups} poor{Unhealthy} veryPoor{Very unhealthy} extremelyPoor{Hazardous} other{Unknown}}'**
  String aqiUsLevel(String level);

  /// No description provided for @aqiEuropeanAdvice.
  ///
  /// In en, this message translates to:
  /// **'{level, select, good{Enjoy your usual outdoor activities.} fair{Enjoy your usual outdoor activities.} moderate{Fine for most people. If you’re sensitive, take it easier when you notice symptoms.} poor{Consider less intense activities outdoors if your eyes or throat feel sore.} veryPoor{Consider less intense activities outdoors. If you’re sensitive, cut down on them.} extremelyPoor{Reduce activities outdoors. If you’re sensitive, avoid them.} other{}}'**
  String aqiEuropeanAdvice(String level);

  /// No description provided for @aqiUsAdvice.
  ///
  /// In en, this message translates to:
  /// **'{level, select, good{Enjoy your usual outdoor activities.} fair{Fine for most people. If you’re very sensitive, keep activities outdoors shorter and easier.} moderate{Fine for most people. If you’re sensitive, keep activities outdoors short and easy.} poor{Cut down on long or intense activities outdoors. If you’re sensitive, avoid them.} veryPoor{Avoid long or intense activities outdoors. If you’re sensitive, exercise indoors only.} extremelyPoor{Avoid all exercise outdoors. If you’re sensitive, stay indoors.} other{}}'**
  String aqiUsAdvice(String level);

  /// No description provided for @pollutants.
  ///
  /// In en, this message translates to:
  /// **'Pollutants'**
  String get pollutants;

  /// No description provided for @pollutantName.
  ///
  /// In en, this message translates to:
  /// **'{pollutant, select, pm25{Fine particles} pm10{Coarse particles} ozone{Ozone} nitrogenDioxide{Nitrogen dioxide} sulphurDioxide{Sulphur dioxide} carbonMonoxide{Carbon monoxide} dust{Desert dust} other{}}'**
  String pollutantName(String pollutant);

  /// No description provided for @airQualityMissing.
  ///
  /// In en, this message translates to:
  /// **'No air quality data for this place'**
  String get airQualityMissing;

  /// The name of a wind force on the Beaufort scale, f0 to f12.
  ///
  /// In en, this message translates to:
  /// **'{force, select, f0{Calm} f1{Light air} f2{Light breeze} f3{Gentle breeze} f4{Moderate breeze} f5{Fresh breeze} f6{Strong breeze} f7{Near gale} f8{Gale} f9{Strong gale} f10{Storm} f11{Violent storm} f12{Hurricane force} other{}}'**
  String beaufort(String force);

  /// No description provided for @compassPoint.
  ///
  /// In en, this message translates to:
  /// **'{point, select, n{N} nne{NNE} ne{NE} ene{ENE} e{E} ese{ESE} se{SE} sse{SSE} s{S} ssw{SSW} sw{SW} wsw{WSW} w{W} wnw{WNW} nw{NW} nnw{NNW} other{}}'**
  String compassPoint(String point);

  /// Where the wind comes from, for example From NNE.
  ///
  /// In en, this message translates to:
  /// **'From {direction}'**
  String windFrom(String direction);

  /// No description provided for @rain.
  ///
  /// In en, this message translates to:
  /// **'Rain'**
  String get rain;

  /// No description provided for @showers.
  ///
  /// In en, this message translates to:
  /// **'Showers'**
  String get showers;

  /// No description provided for @snowfall.
  ///
  /// In en, this message translates to:
  /// **'Snowfall'**
  String get snowfall;

  /// No description provided for @precipitationToday.
  ///
  /// In en, this message translates to:
  /// **'Total for today'**
  String get precipitationToday;

  /// No description provided for @precipitationDry24h.
  ///
  /// In en, this message translates to:
  /// **'None expected in the next 24 hours'**
  String get precipitationDry24h;

  /// No description provided for @precipitationStartsAt.
  ///
  /// In en, this message translates to:
  /// **'Starts around {time}'**
  String precipitationStartsAt(String time);

  /// No description provided for @precipitationPossibleFrom.
  ///
  /// In en, this message translates to:
  /// **'Possible from around {time}'**
  String precipitationPossibleFrom(String time);

  /// No description provided for @precipitationEndsAt.
  ///
  /// In en, this message translates to:
  /// **'Ends around {time}'**
  String precipitationEndsAt(String time);

  /// No description provided for @precipitationGoesOn.
  ///
  /// In en, this message translates to:
  /// **'Continues for the next 24 hours'**
  String get precipitationGoesOn;

  /// No description provided for @precipitationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours, plural, =0{No wet hours} =1{1 wet hour} other{{hours} wet hours}}'**
  String precipitationHours(int hours);

  /// No description provided for @uvLevel.
  ///
  /// In en, this message translates to:
  /// **'{level, select, low{Low} moderate{Moderate} high{High} veryHigh{Very high} extreme{Extreme} other{}}'**
  String uvLevel(String level);

  /// No description provided for @uvAdvice.
  ///
  /// In en, this message translates to:
  /// **'{level, select, low{No protection needed.} moderate{Seek shade around midday. Wear a shirt, sunscreen and a hat.} high{Seek shade around midday. Wear a shirt, sunscreen and a hat.} veryHigh{Avoid being outside around midday. Shirt, sunscreen and a hat are a must.} extreme{Avoid being outside around midday. Shirt, sunscreen and a hat are a must.} other{}}'**
  String uvAdvice(String level);

  /// No description provided for @uvPeak.
  ///
  /// In en, this message translates to:
  /// **'Peaks at {value} around {time}'**
  String uvPeak(String value, String time);

  /// No description provided for @uvClearSky.
  ///
  /// In en, this message translates to:
  /// **'With a clear sky'**
  String get uvClearSky;

  /// No description provided for @uvHighest.
  ///
  /// In en, this message translates to:
  /// **'Highest of the day'**
  String get uvHighest;

  /// No description provided for @sunrise.
  ///
  /// In en, this message translates to:
  /// **'Sunrise'**
  String get sunrise;

  /// No description provided for @sunset.
  ///
  /// In en, this message translates to:
  /// **'Sunset'**
  String get sunset;

  /// No description provided for @moonrise.
  ///
  /// In en, this message translates to:
  /// **'Moonrise'**
  String get moonrise;

  /// No description provided for @moonset.
  ///
  /// In en, this message translates to:
  /// **'Moonset'**
  String get moonset;

  /// No description provided for @daylight.
  ///
  /// In en, this message translates to:
  /// **'Daylight'**
  String get daylight;

  /// No description provided for @sunshine.
  ///
  /// In en, this message translates to:
  /// **'Sunshine'**
  String get sunshine;

  /// No description provided for @sunriseAt.
  ///
  /// In en, this message translates to:
  /// **'Sunrise {time}'**
  String sunriseAt(String time);

  /// No description provided for @sunsetAt.
  ///
  /// In en, this message translates to:
  /// **'Sunset {time}'**
  String sunsetAt(String time);

  /// No description provided for @polarDay.
  ///
  /// In en, this message translates to:
  /// **'The sun doesn’t set today'**
  String get polarDay;

  /// No description provided for @polarNight.
  ///
  /// In en, this message translates to:
  /// **'The sun doesn’t rise today'**
  String get polarNight;

  /// No description provided for @moonPhase.
  ///
  /// In en, this message translates to:
  /// **'{phase, select, newMoon{New moon} waxingCrescent{Waxing crescent} firstQuarter{First quarter} waxingGibbous{Waxing gibbous} fullMoon{Full moon} waningGibbous{Waning gibbous} lastQuarter{Last quarter} waningCrescent{Waning crescent} other{}}'**
  String moonPhase(String phase);

  /// No description provided for @moonPhaseLabel.
  ///
  /// In en, this message translates to:
  /// **'Moon phase'**
  String get moonPhaseLabel;

  /// No description provided for @pressureTrend.
  ///
  /// In en, this message translates to:
  /// **'{trend, select, rising{Rising} falling{Falling} steady{Steady} other{}}'**
  String pressureTrend(String trend);

  /// No description provided for @pressureAtSurface.
  ///
  /// In en, this message translates to:
  /// **'At ground level'**
  String get pressureAtSurface;

  /// No description provided for @visibilityLevel.
  ///
  /// In en, this message translates to:
  /// **'{level, select, dense{Dense fog} foggy{Foggy} hazy{Hazy} fair{Fair} clear{Clear view} other{}}'**
  String visibilityLevel(String level);

  /// How the air feels, judging by the dew point.
  ///
  /// In en, this message translates to:
  /// **'{level, select, dry{Little moisture in the air} pleasant{Pleasant} humid{A little humid} sticky{Humid} oppressive{Oppressively humid} other{}}'**
  String comfort(String level);

  /// No description provided for @dewPointIs.
  ///
  /// In en, this message translates to:
  /// **'Dew point {temperature}'**
  String dewPointIs(String temperature);

  /// No description provided for @cloudLow.
  ///
  /// In en, this message translates to:
  /// **'Low clouds'**
  String get cloudLow;

  /// No description provided for @cloudMid.
  ///
  /// In en, this message translates to:
  /// **'Mid-level clouds'**
  String get cloudMid;

  /// No description provided for @cloudHigh.
  ///
  /// In en, this message translates to:
  /// **'High clouds'**
  String get cloudHigh;

  /// No description provided for @cloudLowHint.
  ///
  /// In en, this message translates to:
  /// **'Up to 3 km'**
  String get cloudLowHint;

  /// No description provided for @cloudMidHint.
  ///
  /// In en, this message translates to:
  /// **'3 to 8 km'**
  String get cloudMidHint;

  /// No description provided for @cloudHighHint.
  ///
  /// In en, this message translates to:
  /// **'Above 8 km'**
  String get cloudHighHint;

  /// No description provided for @duration.
  ///
  /// In en, this message translates to:
  /// **'{hours} h {minutes} min'**
  String duration(int hours, int minutes);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String durationMinutes(int minutes);

  /// No description provided for @showTable.
  ///
  /// In en, this message translates to:
  /// **'Show as table'**
  String get showTable;

  /// No description provided for @showChart.
  ///
  /// In en, this message translates to:
  /// **'Show as chart'**
  String get showChart;

  /// No description provided for @tableTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get tableTime;

  /// No description provided for @searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search for a city'**
  String get searchHint;

  /// No description provided for @searchHintShort.
  ///
  /// In en, this message translates to:
  /// **'City'**
  String get searchHintShort;

  /// No description provided for @searchNoResults.
  ///
  /// In en, this message translates to:
  /// **'Nothing found for “{query}”'**
  String searchNoResults(String query);

  /// No description provided for @searchNoResultsHint.
  ///
  /// In en, this message translates to:
  /// **'Check the spelling or try a bigger city nearby.'**
  String get searchNoResultsHint;

  /// No description provided for @searchFailed.
  ///
  /// In en, this message translates to:
  /// **'The search didn’t work'**
  String get searchFailed;

  /// No description provided for @savedPlaces.
  ///
  /// In en, this message translates to:
  /// **'Saved places'**
  String get savedPlaces;

  /// No description provided for @placeAdded.
  ///
  /// In en, this message translates to:
  /// **'Added'**
  String get placeAdded;

  /// No description provided for @deletePlace.
  ///
  /// In en, this message translates to:
  /// **'Delete {place}'**
  String deletePlace(String place);

  /// No description provided for @placeDeleted.
  ///
  /// In en, this message translates to:
  /// **'{place} deleted'**
  String placeDeleted(String place);

  /// No description provided for @movePlace.
  ///
  /// In en, this message translates to:
  /// **'Reorder {place}'**
  String movePlace(String place);

  /// No description provided for @useMyLocation.
  ///
  /// In en, this message translates to:
  /// **'Use my location'**
  String get useMyLocation;

  /// No description provided for @useMyLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Always shows the weather where you are'**
  String get useMyLocationHint;

  /// No description provided for @locating.
  ///
  /// In en, this message translates to:
  /// **'Finding your location…'**
  String get locating;

  /// No description provided for @locationDenied.
  ///
  /// In en, this message translates to:
  /// **'Location access is off'**
  String get locationDenied;

  /// No description provided for @locationDeniedHint.
  ///
  /// In en, this message translates to:
  /// **'Allow access to see the weather where you are, or search for a city instead.'**
  String get locationDeniedHint;

  /// No description provided for @locationDeniedForeverHint.
  ///
  /// In en, this message translates to:
  /// **'You can allow it in the system settings, or search for a city instead.'**
  String get locationDeniedForeverHint;

  /// No description provided for @locationTurnedOff.
  ///
  /// In en, this message translates to:
  /// **'Location services are turned off'**
  String get locationTurnedOff;

  /// No description provided for @locationTurnedOffHint.
  ///
  /// In en, this message translates to:
  /// **'Turn them on in the system settings, or search for a city instead.'**
  String get locationTurnedOffHint;

  /// No description provided for @locationUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Your location can’t be found'**
  String get locationUnavailable;

  /// No description provided for @locationUnavailableHint.
  ///
  /// In en, this message translates to:
  /// **'Try again later, or search for a city instead.'**
  String get locationUnavailableHint;

  /// No description provided for @allowAccess.
  ///
  /// In en, this message translates to:
  /// **'Allow access'**
  String get allowAccess;

  /// No description provided for @stopUsingLocation.
  ///
  /// In en, this message translates to:
  /// **'Stop using my location'**
  String get stopUsingLocation;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Good to see you'**
  String get welcomeTitle;

  /// No description provided for @welcomeBody.
  ///
  /// In en, this message translates to:
  /// **'Where would you like to see the weather?'**
  String get welcomeBody;

  /// No description provided for @welcomePrivacy.
  ///
  /// In en, this message translates to:
  /// **'No account, no tracking. To look up a forecast, only the coordinates of a place are sent to Open-Meteo, and your own location is rounded to about 1 km.'**
  String get welcomePrivacy;

  /// No description provided for @settingsUnits.
  ///
  /// In en, this message translates to:
  /// **'Units'**
  String get settingsUnits;

  /// No description provided for @settingsUnitSystem.
  ///
  /// In en, this message translates to:
  /// **'Measurement system'**
  String get settingsUnitSystem;

  /// No description provided for @unitSystem.
  ///
  /// In en, this message translates to:
  /// **'{system, select, metric{Metric} imperial{Imperial} custom{Custom} other{}}'**
  String unitSystem(String system);

  /// No description provided for @settingsWindSpeed.
  ///
  /// In en, this message translates to:
  /// **'Wind speed'**
  String get settingsWindSpeed;

  /// No description provided for @settingsAppearance.
  ///
  /// In en, this message translates to:
  /// **'Appearance'**
  String get settingsAppearance;

  /// No description provided for @settingsTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get settingsTheme;

  /// No description provided for @themeMode.
  ///
  /// In en, this message translates to:
  /// **'{mode, select, system{System} light{Light} dark{Dark} other{}}'**
  String themeMode(String mode);

  /// No description provided for @settingsLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get settingsLanguage;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get languageSystem;

  /// No description provided for @settingsUpdates.
  ///
  /// In en, this message translates to:
  /// **'Updates'**
  String get settingsUpdates;

  /// No description provided for @settingsRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh automatically'**
  String get settingsRefresh;

  /// No description provided for @settingsRefreshHint.
  ///
  /// In en, this message translates to:
  /// **'While the app is open'**
  String get settingsRefreshHint;

  /// No description provided for @refreshInterval.
  ///
  /// In en, this message translates to:
  /// **'{interval, select, quarterHour{Every 15 minutes} halfHour{Every 30 minutes} hour{Every hour} manual{Off} other{}}'**
  String refreshInterval(String interval);

  /// No description provided for @settingsStorage.
  ///
  /// In en, this message translates to:
  /// **'Storage'**
  String get settingsStorage;

  /// No description provided for @clearCache.
  ///
  /// In en, this message translates to:
  /// **'Clear saved forecasts'**
  String get clearCache;

  /// No description provided for @clearCacheHint.
  ///
  /// In en, this message translates to:
  /// **'Your places and settings stay as they are.'**
  String get clearCacheHint;

  /// No description provided for @clearCacheConfirm.
  ///
  /// In en, this message translates to:
  /// **'Clear saved forecasts?'**
  String get clearCacheConfirm;

  /// No description provided for @clearCacheConfirmHint.
  ///
  /// In en, this message translates to:
  /// **'They are downloaded again the next time you’re online.'**
  String get clearCacheConfirmHint;

  /// No description provided for @clearCacheAction.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clearCacheAction;

  /// No description provided for @cacheCleared.
  ///
  /// In en, this message translates to:
  /// **'Saved forecasts cleared'**
  String get cacheCleared;

  /// No description provided for @settingsAbout.
  ///
  /// In en, this message translates to:
  /// **'About'**
  String get settingsAbout;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String version(String version);

  /// No description provided for @attribution.
  ///
  /// In en, this message translates to:
  /// **'Weather data by Open-Meteo.com'**
  String get attribution;

  /// No description provided for @attributionHint.
  ///
  /// In en, this message translates to:
  /// **'Licensed under CC BY 4.0. Forecasts, air quality and places come from national weather services, Copernicus and GeoNames.'**
  String get attributionHint;

  /// No description provided for @openSourceLicences.
  ///
  /// In en, this message translates to:
  /// **'Open-source licences'**
  String get openSourceLicences;

  /// No description provided for @linkFailed.
  ///
  /// In en, this message translates to:
  /// **'The link can’t be opened'**
  String get linkFailed;

  /// No description provided for @menuView.
  ///
  /// In en, this message translates to:
  /// **'View'**
  String get menuView;

  /// No description provided for @menuPlaces.
  ///
  /// In en, this message translates to:
  /// **'Places'**
  String get menuPlaces;

  /// No description provided for @menuSettings.
  ///
  /// In en, this message translates to:
  /// **'Settings…'**
  String get menuSettings;

  /// No description provided for @menuSearch.
  ///
  /// In en, this message translates to:
  /// **'Search…'**
  String get menuSearch;

  /// No description provided for @menuPreviousPlace.
  ///
  /// In en, this message translates to:
  /// **'Previous place'**
  String get menuPreviousPlace;

  /// No description provided for @menuNextPlace.
  ///
  /// In en, this message translates to:
  /// **'Next place'**
  String get menuNextPlace;

  /// No description provided for @menuWindow.
  ///
  /// In en, this message translates to:
  /// **'Window'**
  String get menuWindow;

  /// No description provided for @insightRainStarts.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} expected from around {time}.'**
  String insightRainStarts(String kind, String time);

  /// No description provided for @insightRainPossible.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} possible from around {time}.'**
  String insightRainPossible(String kind, String time);

  /// No description provided for @insightRainEnds.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} should ease off around {time}.'**
  String insightRainEnds(String kind, String time);

  /// No description provided for @insightRainAllDay.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} on and off for the next 24 hours.'**
  String insightRainAllDay(String kind);

  /// No description provided for @insightDry.
  ///
  /// In en, this message translates to:
  /// **'Dry for the next 24 hours.'**
  String get insightDry;

  /// No description provided for @insightWarmer.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow will be {degrees} warmer.'**
  String insightWarmer(String degrees);

  /// No description provided for @insightColder.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow will be {degrees} colder.'**
  String insightColder(String degrees);

  /// No description provided for @insightSameTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow will feel much the same.'**
  String get insightSameTomorrow;

  /// No description provided for @insightGusts.
  ///
  /// In en, this message translates to:
  /// **'Gusts reach {speed} around {time}.'**
  String insightGusts(String speed, String time);

  /// No description provided for @insightIce.
  ///
  /// In en, this message translates to:
  /// **'Watch out for icy roads.'**
  String get insightIce;

  /// No description provided for @insightFog.
  ///
  /// In en, this message translates to:
  /// **'Fog makes it hard to see far.'**
  String get insightFog;

  /// No description provided for @insightHeat.
  ///
  /// In en, this message translates to:
  /// **'It will feel like {temperature}. Drink enough and stay in the shade.'**
  String insightHeat(String temperature);

  /// No description provided for @insightCold.
  ///
  /// In en, this message translates to:
  /// **'It will feel like {temperature}. Dress warmly.'**
  String insightCold(String temperature);

  /// No description provided for @insightUv.
  ///
  /// In en, this message translates to:
  /// **'UV peaks at {value} around {time}.'**
  String insightUv(String value, String time);

  /// The level is one of the air quality levels, in lower case.
  ///
  /// In en, this message translates to:
  /// **'Air quality is {level}.'**
  String insightAir(String level);

  /// No description provided for @carNoPlaces.
  ///
  /// In en, this message translates to:
  /// **'Add a place on your phone first'**
  String get carNoPlaces;

  /// No description provided for @carNoPlacesHint.
  ///
  /// In en, this message translates to:
  /// **'Open Tempo and choose a city or use your location.'**
  String get carNoPlacesHint;

  /// No description provided for @carNextHours.
  ///
  /// In en, this message translates to:
  /// **'Next 3 hours'**
  String get carNextHours;

  /// No description provided for @carNext3h.
  ///
  /// In en, this message translates to:
  /// **'{percent} in the next 3 hours'**
  String carNext3h(String percent);

  /// No description provided for @carDry.
  ///
  /// In en, this message translates to:
  /// **'No rain or snow expected'**
  String get carDry;

  /// No description provided for @carWetFrom.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} from around {time}'**
  String carWetFrom(String kind, String time);

  /// No description provided for @carWetUntil.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} until around {time}'**
  String carWetUntil(String kind, String time);

  /// No description provided for @carWetThroughout.
  ///
  /// In en, this message translates to:
  /// **'{kind, select, rain{Rain} snow{Snow} storm{Thunderstorms} ice{Freezing rain} other{Rain}} throughout'**
  String carWetThroughout(String kind);

  /// No description provided for @carDriving.
  ///
  /// In en, this message translates to:
  /// **'Wind and visibility'**
  String get carDriving;

  /// No description provided for @carDrivingIce.
  ///
  /// In en, this message translates to:
  /// **'Roads may be icy'**
  String get carDrivingIce;

  /// No description provided for @carDrivingLowVisibility.
  ///
  /// In en, this message translates to:
  /// **'Poor visibility'**
  String get carDrivingLowVisibility;

  /// No description provided for @carDrivingGusts.
  ///
  /// In en, this message translates to:
  /// **'Strong gusts'**
  String get carDrivingGusts;

  /// No description provided for @routeNotFound.
  ///
  /// In en, this message translates to:
  /// **'There’s nothing here'**
  String get routeNotFound;

  /// No description provided for @routeNotFoundHint.
  ///
  /// In en, this message translates to:
  /// **'The link may be out of date.'**
  String get routeNotFoundHint;

  /// No description provided for @routeNotFoundAction.
  ///
  /// In en, this message translates to:
  /// **'Go to the weather'**
  String get routeNotFoundAction;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ja'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ja':
      return AppLocalizationsJa();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
