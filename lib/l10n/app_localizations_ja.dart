// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Japanese (`ja`).
class AppLocalizationsJa extends AppLocalizations {
  AppLocalizationsJa([String locale = 'ja']) : super(locale);

  @override
  String get appTitle => 'Tempo Weather App';

  @override
  String get appName => 'Tempo';

  @override
  String get actionDone => '完了';

  @override
  String get actionCancel => 'キャンセル';

  @override
  String get actionClose => '閉じる';

  @override
  String get actionEdit => '編集';

  @override
  String get actionDelete => '削除';

  @override
  String get actionUndo => '元に戻す';

  @override
  String get actionRetry => '再試行';

  @override
  String get actionRefresh => '更新';

  @override
  String get actionSearch => '検索';

  @override
  String get actionOpenSettings => '設定を開く';

  @override
  String get actionShowDetails => '詳細を表示';

  @override
  String get navPlaces => '地点';

  @override
  String get navSettings => '設定';

  @override
  String get currentLocation => '現在地';

  @override
  String get now => '今';

  @override
  String get today => '今日';

  @override
  String get tomorrow => '明日';

  @override
  String hourTomorrow(String time) {
    return '明日$time';
  }

  @override
  String feelsLike(String temperature) {
    return '体感 $temperature';
  }

  @override
  String get feelsLikeHigh => '最高体感温度';

  @override
  String get feelsLikeLow => '最低体感温度';

  @override
  String highLow(String high, String low) {
    return '最高$high 最低$low';
  }

  @override
  String get high => '最高';

  @override
  String get low => '最低';

  @override
  String highLowSpoken(String high, String low) {
    return '最高気温$high、最低気温$low';
  }

  @override
  String chanceSpoken(String percent) {
    return '降水確率$percent';
  }

  @override
  String condition(String condition) {
    String _temp0 = intl.Intl.selectLogic(condition, {
      'clear': '快晴',
      'mostlyClear': '晴れ',
      'partlyCloudy': '晴れ時々曇り',
      'overcast': '曇り',
      'fog': '霧',
      'rimeFog': '着氷性の霧',
      'lightDrizzle': '弱い霧雨',
      'drizzle': '霧雨',
      'heavyDrizzle': '強い霧雨',
      'lightFreezingDrizzle': '弱い着氷性の霧雨',
      'freezingDrizzle': '着氷性の霧雨',
      'lightRain': '小雨',
      'rain': '雨',
      'heavyRain': '強い雨',
      'lightFreezingRain': '弱い着氷性の雨',
      'freezingRain': '着氷性の雨',
      'lightSnow': '小雪',
      'snow': '雪',
      'heavySnow': '大雪',
      'snowGrains': '霧雪',
      'lightShowers': '弱いにわか雨',
      'showers': 'にわか雨',
      'heavyShowers': '激しいにわか雨',
      'lightSnowShowers': '弱いにわか雪',
      'snowShowers': 'にわか雪',
      'thunderstorm': '雷雨',
      'thunderstormWithHail': 'ひょうを伴う雷雨',
      'heavyThunderstorm': '激しい雷雨',
      'heavyThunderstormWithHail': 'ひょうを伴う激しい雷雨',
      'other': '不明',
    });
    return '$_temp0';
  }

  @override
  String get conditionClearNight => '快晴';

  @override
  String get conditionMostlyClearNight => '晴れ';

  @override
  String updatedAt(String time) {
    return '$time更新';
  }

  @override
  String updatedOnDay(String day, String time) {
    return '$day曜 $time更新';
  }

  @override
  String get updatedJustNow => 'たった今更新';

  @override
  String updatedMinutesAgo(int minutes) {
    String _temp0 = intl.Intl.pluralLogic(
      minutes,
      locale: localeName,
      other: '$minutes分前に更新',
    );
    return '$_temp0';
  }

  @override
  String updatedHoursAgo(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '$hours時間前に更新',
    );
    return '$_temp0';
  }

  @override
  String updatedDaysAgo(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days日前に更新',
      one: '昨日更新',
    );
    return '$_temp0';
  }

  @override
  String get updating => '更新中…';

  @override
  String get failureUnreachable => '気象サービスに接続できません';

  @override
  String get failureUnreachableHint => 'インターネット接続を確認してください。';

  @override
  String get failureRateLimited => 'リクエストが多すぎます';

  @override
  String get failureRateLimitedHint => '無料の気象サービスの利用上限に達しました。しばらくしてからお試しください。';

  @override
  String get failureServer => '気象サービスで問題が発生しています';

  @override
  String get failureServerHint => '通常は数分で復旧します。';

  @override
  String get failureMalformed => 'データを読み取れません';

  @override
  String get failureMalformedHint => '公衆Wi-Fiをご利用の場合は、先にログインが必要なことがあります。';

  @override
  String hourlyTitle(int hours) {
    return '$hours時間予報';
  }

  @override
  String dailyTitle(int days) {
    return '$days日間予報';
  }

  @override
  String get backToNow => '現在に戻る';

  @override
  String hourSpoken(
    String time,
    String temperature,
    String condition,
    String chance,
  ) {
    return '$time、$temperature、$condition、$chance';
  }

  @override
  String get briefingTitle => 'ひとこと予報';

  @override
  String get briefingSource => 'この端末で作成';

  @override
  String get airQuality => '空気質';

  @override
  String get wind => '風';

  @override
  String get precipitation => '降水';

  @override
  String get uvIndex => 'UVインデックス';

  @override
  String get sunAndMoon => '太陽と月';

  @override
  String get cloudCover => '雲量';

  @override
  String get humidity => '湿度';

  @override
  String get dewPoint => '露点温度';

  @override
  String get pressure => '気圧';

  @override
  String get visibility => '視程';

  @override
  String get temperature => '気温';

  @override
  String get windForce => '風力';

  @override
  String get gustsStrongest => 'この日の最大瞬間風速';

  @override
  String get gusts => '最大瞬間風速';

  @override
  String get direction => '風向';

  @override
  String get chanceOfPrecipitation => '降水確率';

  @override
  String get aqiEuropean => '欧州指数';

  @override
  String get aqiUs => '米国指数';

  @override
  String aqiEuropeanLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': '良い',
      'fair': '普通',
      'moderate': '中程度',
      'poor': '悪い',
      'veryPoor': '非常に悪い',
      'extremelyPoor': '極めて悪い',
      'other': '不明',
    });
    return '$_temp0';
  }

  @override
  String aqiUsLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': '良い',
      'fair': '並',
      'moderate': '敏感な人には良くない',
      'poor': '健康に良くない',
      'veryPoor': '極めて健康に良くない',
      'extremelyPoor': '危険',
      'other': '不明',
    });
    return '$_temp0';
  }

  @override
  String aqiEuropeanAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': '普段どおり屋外で過ごせます。',
      'fair': '普段どおり屋外で過ごせます。',
      'moderate': 'ほとんどの人には問題ありません。敏感な人は、症状が出たら激しい運動を控えめにしましょう。',
      'poor': '目やのどに症状があるときは、屋外での激しい運動を控えめにしましょう。',
      'veryPoor': '屋外での激しい運動は控えめに。敏感な人は屋外での活動を減らしましょう。',
      'extremelyPoor': '屋外での活動を減らしましょう。敏感な人は避けてください。',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String aqiUsAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'good': '普段どおり屋外で過ごせます。',
      'fair': 'ほとんどの人には問題ありません。特に敏感な人は、屋外での活動を短めにして無理をしないようにしましょう。',
      'moderate': 'ほとんどの人には問題ありません。敏感な人は、屋外での活動を短時間の軽いものにしましょう。',
      'poor': '屋外での長時間の活動や激しい運動は控えめに。敏感な人は避けましょう。',
      'veryPoor': '屋外での長時間の活動や激しい運動は避けましょう。敏感な人は、運動を屋内だけにしてください。',
      'extremelyPoor': '屋外での運動はすべて避けてください。敏感な人は屋内で過ごしましょう。',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get pollutants => '汚染物質';

  @override
  String pollutantName(String pollutant) {
    String _temp0 = intl.Intl.selectLogic(pollutant, {
      'pm25': '微小粒子状物質',
      'pm10': '粒子状物質',
      'ozone': 'オゾン',
      'nitrogenDioxide': '二酸化窒素',
      'sulphurDioxide': '二酸化硫黄',
      'carbonMonoxide': '一酸化炭素',
      'dust': '砂じん',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get airQualityMissing => 'この地点の空気質データはありません';

  @override
  String beaufort(String force) {
    String _temp0 = intl.Intl.selectLogic(force, {
      'f0': '静穏',
      'f1': '至軽風',
      'f2': '軽風',
      'f3': '軟風',
      'f4': '和風',
      'f5': '疾風',
      'f6': '雄風',
      'f7': '強風',
      'f8': '疾強風',
      'f9': '大強風',
      'f10': '全強風',
      'f11': '暴風',
      'f12': '颶風',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String compassPoint(String point) {
    String _temp0 = intl.Intl.selectLogic(point, {
      'n': '北',
      'nne': '北北東',
      'ne': '北東',
      'ene': '東北東',
      'e': '東',
      'ese': '東南東',
      'se': '南東',
      'sse': '南南東',
      's': '南',
      'ssw': '南南西',
      'sw': '南西',
      'wsw': '西南西',
      'w': '西',
      'wnw': '西北西',
      'nw': '北西',
      'nnw': '北北西',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String windFrom(String direction) {
    return '$directionの風';
  }

  @override
  String get rain => '雨';

  @override
  String get showers => 'にわか雨';

  @override
  String get snowfall => '降雪';

  @override
  String get precipitationToday => '今日の合計';

  @override
  String get precipitationDry24h => '今後24時間、降水の予想はありません';

  @override
  String precipitationStartsAt(String time) {
    return '$timeごろから';
  }

  @override
  String precipitationPossibleFrom(String time) {
    return '$timeごろから可能性あり';
  }

  @override
  String precipitationEndsAt(String time) {
    return '$timeごろまで';
  }

  @override
  String get precipitationGoesOn => '今後24時間続く見込み';

  @override
  String precipitationHours(int hours) {
    String _temp0 = intl.Intl.pluralLogic(
      hours,
      locale: localeName,
      other: '降水 $hours時間',
      zero: '降水なし',
    );
    return '$_temp0';
  }

  @override
  String uvLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'low': '弱い',
      'moderate': '中程度',
      'high': '強い',
      'veryHigh': '非常に強い',
      'extreme': '極端に強い',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String uvAdvice(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'low': '安心して屋外で過ごせます。',
      'moderate': '日中は日陰を利用し、長袖シャツ、日焼け止め、帽子を活用しましょう。',
      'high': '日中は日陰を利用し、長袖シャツ、日焼け止め、帽子を活用しましょう。',
      'veryHigh': '日中の外出はできるだけ控えましょう。長袖シャツ、日焼け止め、帽子は必須です。',
      'extreme': '日中の外出はできるだけ控えましょう。長袖シャツ、日焼け止め、帽子は必須です。',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String uvPeak(String value, String time) {
    return 'ピークは$timeごろ、$value';
  }

  @override
  String get uvClearSky => '快晴の場合';

  @override
  String get uvHighest => '一日の最大';

  @override
  String get sunrise => '日の出';

  @override
  String get sunset => '日の入り';

  @override
  String get moonrise => '月の出';

  @override
  String get moonset => '月の入り';

  @override
  String get daylight => '昼の長さ';

  @override
  String get sunshine => '日照時間';

  @override
  String sunriseAt(String time) {
    return '日の出 $time';
  }

  @override
  String sunsetAt(String time) {
    return '日の入り $time';
  }

  @override
  String get polarDay => '今日は太陽が沈みません';

  @override
  String get polarNight => '今日は太陽が昇りません';

  @override
  String moonPhase(String phase) {
    String _temp0 = intl.Intl.selectLogic(phase, {
      'newMoon': '新月',
      'waxingCrescent': '三日月',
      'firstQuarter': '上弦の月',
      'waxingGibbous': '十三夜月',
      'fullMoon': '満月',
      'waningGibbous': '寝待月',
      'lastQuarter': '下弦の月',
      'waningCrescent': '有明月',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get moonPhaseLabel => '月の満ち欠け';

  @override
  String pressureTrend(String trend) {
    String _temp0 = intl.Intl.selectLogic(trend, {
      'rising': '上昇中',
      'falling': '下降中',
      'steady': '安定',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get pressureAtSurface => '地上気圧';

  @override
  String visibilityLevel(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'dense': '濃い霧',
      'foggy': '霧',
      'hazy': 'かすみ',
      'fair': '良好',
      'clear': '見通しが良い',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String comfort(String level) {
    String _temp0 = intl.Intl.selectLogic(level, {
      'dry': '空気中の水分は少なめ',
      'pleasant': '快適',
      'humid': 'やや湿っぽい',
      'sticky': '蒸し暑い',
      'oppressive': '非常に蒸し暑い',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String dewPointIs(String temperature) {
    return '露点温度 $temperature';
  }

  @override
  String get cloudLow => '下層雲';

  @override
  String get cloudMid => '中層雲';

  @override
  String get cloudHigh => '上層雲';

  @override
  String get cloudLowHint => '3kmまで';

  @override
  String get cloudMidHint => '3～8km';

  @override
  String get cloudHighHint => '8kmより上';

  @override
  String duration(int hours, int minutes) {
    return '$hours時間$minutes分';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes分';
  }

  @override
  String get showTable => '表で表示';

  @override
  String get showChart => 'グラフで表示';

  @override
  String get tableTime => '時刻';

  @override
  String get searchHint => '都市を検索';

  @override
  String get searchHintShort => '都市名';

  @override
  String searchNoResults(String query) {
    return '「$query」は見つかりませんでした';
  }

  @override
  String get searchNoResultsHint => '表記を確認するか、近くの大きな都市でお試しください。';

  @override
  String get searchFailed => '検索できませんでした';

  @override
  String get savedPlaces => '保存した地点';

  @override
  String get placeAdded => '追加済み';

  @override
  String deletePlace(String place) {
    return '$placeを削除';
  }

  @override
  String placeDeleted(String place) {
    return '$placeを削除しました';
  }

  @override
  String movePlace(String place) {
    return '$placeを並べ替え';
  }

  @override
  String get useMyLocation => '現在地を使用';

  @override
  String get useMyLocationHint => 'いまいる場所の天気をいつも表示します';

  @override
  String get locating => '現在地を取得中…';

  @override
  String get locationDenied => '位置情報へのアクセスがオフです';

  @override
  String get locationDeniedHint => '現在地の天気を見るにはアクセスを許可してください。都市を検索することもできます。';

  @override
  String get locationDeniedForeverHint => 'システム設定で許可できます。都市を検索することもできます。';

  @override
  String get locationTurnedOff => '位置情報サービスがオフです';

  @override
  String get locationTurnedOffHint => 'システム設定でオンにできます。都市を検索することもできます。';

  @override
  String get locationUnavailable => '現在地を取得できません';

  @override
  String get locationUnavailableHint => 'しばらくしてからお試しください。都市を検索することもできます。';

  @override
  String get allowAccess => 'アクセスを許可';

  @override
  String get stopUsingLocation => '現在地の使用をやめる';

  @override
  String get welcomeTitle => 'ようこそ';

  @override
  String get welcomeBody => 'どこの天気を見ますか？';

  @override
  String get welcomePrivacy =>
      'アカウントもトラッキングもありません。予報の取得時にOpen-Meteoへ送信されるのは地点の座標だけで、現在地は約1km単位に丸められます。';

  @override
  String get settingsUnits => '単位';

  @override
  String get settingsUnitSystem => '単位系';

  @override
  String unitSystem(String system) {
    String _temp0 = intl.Intl.selectLogic(system, {
      'metric': 'メートル法',
      'imperial': '米国式',
      'custom': 'カスタム',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsWindSpeed => '風速';

  @override
  String get settingsAppearance => '外観';

  @override
  String get settingsTheme => 'テーマ';

  @override
  String themeMode(String mode) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'system': 'システム',
      'light': 'ライト',
      'dark': 'ダーク',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsLanguage => '言語';

  @override
  String get languageSystem => 'システム';

  @override
  String get settingsUpdates => '更新';

  @override
  String get settingsRefresh => '自動更新';

  @override
  String get settingsRefreshHint => 'アプリを開いている間';

  @override
  String refreshInterval(String interval) {
    String _temp0 = intl.Intl.selectLogic(interval, {
      'quarterHour': '15分ごと',
      'halfHour': '30分ごと',
      'hour': '1時間ごと',
      'manual': 'オフ',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get settingsStorage => 'ストレージ';

  @override
  String get clearCache => '保存済みの予報を消去';

  @override
  String get clearCacheHint => '地点と設定はそのまま残ります。';

  @override
  String get clearCacheConfirm => '保存済みの予報を消去しますか？';

  @override
  String get clearCacheConfirmHint => '次にオンラインになったときに再度ダウンロードされます。';

  @override
  String get clearCacheAction => '消去';

  @override
  String get cacheCleared => '保存済みの予報を消去しました';

  @override
  String get settingsAbout => 'このアプリについて';

  @override
  String version(String version) {
    return 'バージョン $version';
  }

  @override
  String get attribution => '気象データ：Open-Meteo.com';

  @override
  String get attributionHint =>
      'CC BY 4.0ライセンス。予報、空気質、地名は各国の気象機関、Copernicus、GeoNamesのデータに基づいています。';

  @override
  String get openSourceLicences => 'オープンソースライセンス';

  @override
  String get linkFailed => 'リンクを開けません';

  @override
  String get menuView => '表示';

  @override
  String get menuPlaces => '地点';

  @override
  String get menuSettings => '設定…';

  @override
  String get menuSearch => '検索…';

  @override
  String get menuPreviousPlace => '前の地点';

  @override
  String get menuNextPlace => '次の地点';

  @override
  String get menuWindow => 'ウインドウ';

  @override
  String insightRainStarts(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$timeごろから$_temp0になりそうです。';
  }

  @override
  String insightRainPossible(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$timeごろから$_temp0の可能性があります。';
  }

  @override
  String insightRainEnds(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$_temp0は$timeごろに弱まりそうです。';
  }

  @override
  String insightRainAllDay(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '今後24時間は断続的に$_temp0の見込みです。';
  }

  @override
  String get insightDry => '今後24時間は降水の心配はなさそうです。';

  @override
  String insightWarmer(String degrees) {
    return '明日の最高気温は今日より$degrees高くなりそうです。';
  }

  @override
  String insightColder(String degrees) {
    return '明日の最高気温は今日より$degrees低くなりそうです。';
  }

  @override
  String get insightSameTomorrow => '明日も今日と同じくらいの気温です。';

  @override
  String insightGusts(String speed, String time) {
    return '$timeごろに最大瞬間風速$speedの風が吹きそうです。';
  }

  @override
  String get insightIce => '路面の凍結にご注意ください。';

  @override
  String get insightFog => '霧で見通しが悪くなっています。';

  @override
  String insightHeat(String temperature) {
    return '体感温度は$temperatureまで上がりそうです。水分補給と日陰を心がけましょう。';
  }

  @override
  String insightCold(String temperature) {
    return '体感温度は$temperatureまで下がりそうです。暖かくしてお出かけください。';
  }

  @override
  String insightUv(String value, String time) {
    return 'UVインデックスは$timeごろに$valueまで上がりそうです。';
  }

  @override
  String insightAir(String level) {
    return '空気質は「$level」です。';
  }

  @override
  String get carNoPlaces => '先にスマートフォンで地点を追加してください';

  @override
  String get carNoPlacesHint => 'Tempoを開き、都市を選ぶか現在地を使用してください。';

  @override
  String get carNextHours => '今後3時間';

  @override
  String carNext3h(String percent) {
    return '今後3時間で$percent';
  }

  @override
  String get carDry => '雨や雪の予報はありません';

  @override
  String carWetFrom(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$timeごろから$_temp0';
  }

  @override
  String carWetUntil(String kind, String time) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$timeごろまで$_temp0';
  }

  @override
  String carWetThroughout(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'rain': '雨',
      'snow': '雪',
      'storm': '雷雨',
      'ice': '着氷性の雨',
      'other': '雨',
    });
    return '$_temp0が続きます';
  }

  @override
  String get carDriving => '風と視程';

  @override
  String get carDrivingIce => '路面凍結のおそれ';

  @override
  String get carDrivingLowVisibility => '視界不良';

  @override
  String get carDrivingGusts => '突風に注意';

  @override
  String get routeNotFound => 'ここには何もありません';

  @override
  String get routeNotFoundHint => 'リンクが古い可能性があります。';

  @override
  String get routeNotFoundAction => '天気を表示';
}
