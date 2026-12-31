/// Where a request is made for, and the name its response is stored under.
typedef Spot = ({String id, double latitude, double longitude});

/// Data together with the moment it was downloaded.
typedef Snapshot<T> = ({T data, DateTime fetchedAt});

extension SnapshotX<T> on Snapshot<T> {
  /// Whether the data is younger than [maxAge] at the time [now].
  bool isFreshAt(DateTime now, {required Duration maxAge}) =>
      now.difference(fetchedAt) < maxAge;

  /// Converts the data and keeps its age.
  Snapshot<R> map<R>(R Function(T data) convert) =>
      (data: convert(data), fetchedAt: fetchedAt);
}
