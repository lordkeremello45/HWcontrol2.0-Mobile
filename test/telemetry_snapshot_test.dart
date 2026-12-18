import 'package:flutter_test/flutter_test.dart';
import 'package:hwcontrol_mobile/shared/models/telemetry_snapshot.dart';

void main() {
  group('TelemetrySnapshot.fromJson', () {
    test('parses valid readings and normalizes timestamp to UTC', () {
      final snapshot = TelemetrySnapshot.fromJson(<String, dynamic>{
        'schemaVersion': 1,
        'collectedAt': '2026-12-18T10:00:00+03:00',
        'cpuTemperatureC': 51.5,
        'gpuTemperatureC': 63,
        'cpuUsagePercent': 27.2,
        'memoryUsagePercent': 72,
        'fanRpm': 1150,
      });

      expect(snapshot.cpuTemperatureC, 51.5);
      expect(snapshot.gpuTemperatureC, 63);
      expect(snapshot.cpuUsagePercent, 27.2);
      expect(snapshot.memoryUsagePercent, 72);
      expect(snapshot.fanRpm, 1150);
      expect(snapshot.collectedAt.isUtc, isTrue);
    });

    test('keeps absent, malformed, and out-of-range readings unavailable', () {
      final snapshot = TelemetrySnapshot.fromJson(<String, dynamic>{
        'schemaVersion': 1,
        'collectedAt': '2026-12-18T10:00:00Z',
        'cpuTemperatureC': 999,
        'gpuTemperatureC': 'unknown',
        'cpuUsagePercent': -1,
        'memoryUsagePercent': 101,
        'fanRpm': double.infinity,
      });

      expect(snapshot.cpuTemperatureC, isNull);
      expect(snapshot.gpuTemperatureC, isNull);
      expect(snapshot.cpuUsagePercent, isNull);
      expect(snapshot.memoryUsagePercent, isNull);
      expect(snapshot.fanRpm, isNull);
    });

    test('rejects an unsupported schema version', () {
      expect(
        () => TelemetrySnapshot.fromJson(<String, dynamic>{
          'schemaVersion': 0,
          'collectedAt': '2026-12-18T10:00:00Z',
        }),
        throwsFormatException,
      );
    });

    test('rejects a missing or invalid timestamp', () {
      expect(
        () => TelemetrySnapshot.fromJson(<String, dynamic>{
          'schemaVersion': 1,
          'collectedAt': 'not-a-date',
        }),
        throwsFormatException,
      );
    });
  });
}
