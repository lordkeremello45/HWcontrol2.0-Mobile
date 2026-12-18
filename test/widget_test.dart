import 'package:flutter_test/flutter_test.dart';
import 'package:hwcontrol_mobile/app/app.dart';

void main() {
  testWidgets('renders the monitoring overview', (WidgetTester tester) async {
    await tester.pumpWidget(const HWcontrolMobileApp());
    expect(find.text('HWcontrol'), findsOneWidget);
    expect(find.text('Your system at a glance'), findsOneWidget);
    expect(find.text('No desktop connected'), findsOneWidget);
  });
}
