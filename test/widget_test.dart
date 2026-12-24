import 'package:flutter_test/flutter_test.dart';
import 'package:beard_ai/main.dart';

void main() {
  testWidgets('BEARD AI home screen loads', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    expect(find.text('BEARD AI'), findsOneWidget);
    expect(find.text('Know your beard.\nOwn your style.'), findsOneWidget);
    expect(find.text('START BEARD ANALYSIS'), findsOneWidget);
    expect(find.text('Beard styles'), findsOneWidget);
  });

  testWidgets('Analysis button displays coming soon message', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    // The bottom navigation bar reduces the visible body height, so make
    // sure the button is scrolled into view before tapping it.
    await tester.ensureVisible(find.text('START BEARD ANALYSIS'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('START BEARD ANALYSIS'));
    await tester.pumpAndSettle();

    expect(find.text('Beard analysis'), findsOneWidget);
    expect(find.text('Got it'), findsOneWidget);
  });
}
