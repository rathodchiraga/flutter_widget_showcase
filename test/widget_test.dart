import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_widget_showcase/app/app.dart';

void main() {
  testWidgets('opens the Button Widgets screen', (tester) async {
    await tester.pumpWidget(const ShowcaseApp());

    await tester.tap(find.text('Button Widgets'));
    await tester.pumpAndSettle();

    expect(find.text('ElevatedButton'), findsOneWidget);
  });
}
