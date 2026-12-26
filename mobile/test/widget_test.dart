import 'package:flutter_test/flutter_test.dart';
import 'package:opspulse_mobile/main.dart';

void main() {
  testWidgets('OpsPulse starts on branded splash screen', (tester) async {
    await tester.pumpWidget(const OpsPulseApp());
    expect(find.text('OpsPulse'), findsOneWidget);
    expect(find.text('Business Operations Platform'), findsOneWidget);
  });
}
