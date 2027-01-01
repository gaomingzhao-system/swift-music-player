/// Where a request is made for, and the name its response is stored under.
typedef Spot = ({String id, double latitude, double longitude});

/// Data together with the moment it was downloaded.
///
/// It `isElsewhere` if it was downloaded for a spot nearby, which the device
/// has left since. That is better than nothing until the right data arrives.
typedef Snapshot<T> = ({T data, DateTime fetchedAt, bool isElsewhere});

extension SnapshotX<T> on Snapshot<T> {
  /// Whether the data is for the right spot and younger than [maxAge] at the
  /// time [now].
  bool isFreshAt(DateTime now, {required Duration maxAge}) {
    final age = now.difference(fetchedAt);
    // Data from the future was downloaded before somebody corrected the clock.
    return !isElsewhere && age < maxAge && age > const Duration(minutes: -1);
  }
}
