import 'package:flutter_test/flutter_test.dart';
import 'package:seersmedia/main.dart';

void main() {
  testWidgets('App renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const TixooApp());

    // Verify the app renders the home screen with search bar
    expect(find.text('Search for events'), findsOneWidget);
    expect(find.text('Haldwani'), findsOneWidget);
  });
}
