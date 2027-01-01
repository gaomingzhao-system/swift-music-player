/// Names people type that the index lists differently, or not at all.
///
/// Prefectures are not searchable, so those whose capital has another name
/// lead to the capital. Values are spelled exactly as the index spells them.
const _alias = {
  '東京': '東京都',
  '大阪府': '大阪市',
  '京都府': '京都市',
  '北海道': '札幌市',
  '岩手': '盛岡市',
  '宮城': '仙台',
  '茨城': '水戸市',
  '栃木': '宇都宮市',
  '群馬': '前橋市',
  '埼玉': 'さいたま',
  '神奈川': '横浜市',
  '石川': '金沢市',
  '山梨': '甲府市',
  '愛知': '名古屋市',
  '三重': '津市',
  '滋賀': '大津市',
  '兵庫': '神戸市',
  '島根': '松江市',
  '香川': '高松市',
  '愛媛': '松山',
  '沖縄': '那覇市',
  '富山': 'Toyama-shi',
  '高知': 'Kochi-shi',
  '釜山': '釜山広域市',
};

final _japanese = RegExp('[ぁ-ヿ㐀-鿿]');
final _shortKanji = RegExp(r'^[㐀-鿿々]{1,2}$');
final _prefecture = RegExp(r'(?<=..)県$');
final _municipality = RegExp(r'(?<=..)[市区町村]$');

/// The names to look up for [input], at most five, each sent as one request.
///
/// The Open-Meteo index keeps one Japanese name per place, sometimes with its
/// suffix (大阪市, 品川区) and sometimes without (仙台, 渋谷), and names of one
/// or two characters match exactly instead of by prefix.
Set<String> placeQueries(String input) {
  final name = input.trim();
  final base = name.replaceFirst(_prefecture, '');
  return switch (_alias[base]) {
    final alias? => {base, if (base.length < 3) '$base市', alias},
    _ when _shortKanji.hasMatch(base) => {
      if (base.length > 1) base,
      for (final suffix in const ['市', '区', '町', '村']) '$base$suffix',
    },
    _ => {base, base.replaceFirst(_municipality, '')},
  };
}

/// The language to search in: Japanese names are found only with `ja`.
String placeLanguage(String input, {required String fallback}) =>
    _japanese.hasMatch(input) ? 'ja' : fallback;
