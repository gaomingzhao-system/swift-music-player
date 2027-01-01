import 'package:freezed_annotation/freezed_annotation.dart';

part 'car_page.freezed.dart';

/// What a page on the display of a car says, whoever draws it.
///
/// Titles name what something is about and stay the same whatever the weather
/// does. Android Auto takes a page with other titles, or with more rows, for
/// another step of the driver, and closes an app after five of them.
@freezed
sealed class CarPage with _$CarPage {
  const factory({
    required String title,
    required List<CarSection> sections,

    /// Stands in for the sections if there are none.
    @Default('') String emptyTitle,
    @Default('') String emptyHint,
  }) = _CarPage;
}

@freezed
sealed class CarSection with _$CarSection {
  const factory({
    required String title,
    required List<CarRow> rows,

    /// How recent the rows are.
    String? note,
  }) = _CarSection;
}

/// A line that can be taken in at a glance.
@freezed
sealed class const CarRow._() with _$CarRow {
  const factory({
    required String title,
    required String detail,

    /// The path of an asset.
    String? image,

    /// The place whose page opens when the driver picks this row.
    String? opensPlaceId,
  }) = _CarRow;

  /// Stays the same when the row is updated. A tap that is on its way at that
  /// moment would be lost otherwise.
  String get id => '$opensPlaceId/$title';
}
