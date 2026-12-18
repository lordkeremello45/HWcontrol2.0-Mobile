import 'package:flutter_test/flutter_test.dart';
import 'package:hwcontrol_mobile/app/app_theme.dart';

void main() {
  group('AppColors.fromHex', () {
    test('converts six-digit HEX to opaque Flutter color', () {
      expect(AppColors.fromHex('#168BFF').toARGB32(), 0xFF168BFF);
      expect(AppColors.fromHex('0B1220').toARGB32(), 0xFF0B1220);
    });

    test('rejects invalid HEX formats', () {
      expect(() => AppColors.fromHex('#FFF'), throwsFormatException);
      expect(() => AppColors.fromHex('#GG0000'), throwsFormatException);
      expect(() => AppColors.fromHex('#12345678'), throwsFormatException);
    });
  });
}
