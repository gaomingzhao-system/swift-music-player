/// Names the place at some coordinates.
abstract interface class PlaceNamer {
  /// The town around the coordinates, or null if nobody knows its name.
  Future<PlaceName?> nameOf({
    required double latitude,
    required double longitude,
    required String language,
  });
}

/// What a place is called.
typedef PlaceName = ({
  String name,
  String? region,
  String? country,
  String? countryCode,
});
