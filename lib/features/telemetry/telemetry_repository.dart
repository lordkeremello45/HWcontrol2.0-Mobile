import '../../shared/models/telemetry_snapshot.dart';

/// Read-only boundary for telemetry sources.
///
/// Implementations may connect to the authenticated desktop Bridge later.
/// This interface deliberately exposes no command or control operation.
abstract interface class TelemetryRepository {
  Stream<TelemetrySnapshot> watchTelemetry();
}
