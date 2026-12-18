/// A telemetry reading returned by the desktop Bridge.
///
/// A missing value means the sensor is unavailable or has not reported yet;
/// clients must not replace it with a fabricated/default measurement.
class TelemetryValue {
  const TelemetryValue({
    required this.sensorId,
    required this.label,
    required this.unit,
    required this.observedAt,
    this.value,
  });

  final String sensorId;
  final String label;
  final String unit;
  final DateTime observedAt;
  final num? value;

  bool get isAvailable => value != null;
}
