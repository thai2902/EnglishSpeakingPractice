import 'package:flutter_test/flutter_test.dart';
import 'package:speak_buddy/main.dart';

void main() {
  testWidgets('App loads without crashing', (WidgetTester tester) async {
    await tester.pumpWidget(const SpeakBuddyApp());
    await tester.pumpAndSettle();
    // Verify app renders
    expect(find.byType(SpeakBuddyApp), findsOneWidget);
  });
}
