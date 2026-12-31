/// Finds out where the device is.
abstract interface class DeviceLocator {
  /// Locates the device roughly, which is all a forecast needs.
  ///
  /// Shows the system's permission prompt only if [mayAsk] is true.
  Future<DeviceFix> locate({required bool mayAsk});

  /// Opens the system settings where the user can lift [problem].
  Future<void> openSettings(LocationProblem problem);
}

/// The outcome of locating the device.
sealed class const DeviceFix();

final class const DeviceFound({
  required final double latitude,
  required final double longitude,
}) extends DeviceFix;

final class const DeviceNotFound(final LocationProblem problem)
    extends DeviceFix;

/// Why the device could not be located.
enum LocationProblem {
  /// The user has not granted access, but can still be asked.
  denied,

  /// Only the system settings can grant access now.
  deniedForever,

  /// Location is turned off for the whole device.
  turnedOff,

  /// There is no way to locate this device, or it took too long.
  unavailable,
}
