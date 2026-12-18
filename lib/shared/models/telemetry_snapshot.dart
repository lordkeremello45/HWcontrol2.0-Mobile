/// Immutable, read-only telemetry received from the desktop Bridge.
///
/// Null means the Bridge did not provide a valid reading. The UI must never
/// replace missing values with fabricated or cached sample measurements.
class TelemetrySnapshot {
  const TelemetrySnapshot({
    required this.schemaVersion,
    required this.collectedAt,
    this.cpuTemperatureC,
    this.gpuTemperatureC,
    this.cpuUsagePercent,
    this.memoryUsagePercent,
    this.fanRpm,
  });

  final int schemaVersion;
  final DateTime collectedAt;
  final double? cpuTemperatureC;
  final double? gpuTemperatureC;
  final double? cpuUsagePercent;
  final double? memoryUsagePercent;
  final double? fanRpm;

  factory TelemetrySnapshot.fromJson(Map<String, dynamic> json) {
    final version = json['schemaVersion'];
    final timestamp = json['collectedAt'];

    if (version is! int || version < 1) {
      throw const FormatException('Invalid telemetry schemaVersion.');
    }
    if (timestamp is! String) {
      throw const FormatException('Missing telemetry collectedAt.');
    }

    final collectedAt = DateTime.tryParse(timestamp);
    if (collectedAt == null) {
      throw const FormatException('Invalid telemetry collectedAt.');
    }

    return TelemetrySnapshot(
      schemaVersion: version,
      collectedAt: collectedAt.toUtc(),
      cpuTemperatureC: _boundedNumber(json['cpuTemperatureC'], -40, 150),
      gpuTemperatureC: _boundedNumber(json['gpuTemperatureC'], -40, 150),
      cpuUsagePercent: _boundedNumber(json['cpuUsagePercent'], 0, 100),
      memoryUsagePercent: _boundedNumber(json['memoryUsagePercent'], 0, 100),
      fanRpm: _boundedNumber(json['fanRpm'], 0, 100000),
    );
  }

  static double? _boundedNumber(Object? value, double min, double max) {
    if (value is! num) return null;
    final number = value.toDouble();
    if (!number.isFinite || number < min || number > max) return null;
    return number;
  }
}
