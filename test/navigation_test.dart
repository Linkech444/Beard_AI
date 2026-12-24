import 'package:beard_ai/app/app_shell.dart';
import 'package:beard_ai/main.dart';
import 'package:beard_ai/screens/beard_styles_screen.dart';
import 'package:beard_ai/screens/home_screen.dart';
import 'package:beard_ai/screens/profile_screen.dart';
import 'package:beard_ai/screens/shaving_guide_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

// The app shell keeps all four screens alive inside an IndexedStack, so
// `find.byType(SomeScreen)` also matches screens that are NOT currently
// visible. These helpers make the tests check the *visible* screen.

/// Finds a label inside the bottom navigation bar only, so it cannot
/// collide with similar text elsewhere (e.g. the home feature cards).
Finder _navLabel(String label) =>
    find.descendant(of: find.byType(NavigationBar), matching: find.text(label));

/// Finds [screen] only if it is the visible, hit-testable destination.
/// An inactive IndexedStack child is built but not hit-testable.
Finder _visible(Type screen) => find.byType(screen).hitTestable();

/// Finds the "COMING SOON" badge inside one specific screen.
Finder _comingSoonIn(Type screen) => find.descendant(
  of: find.byType(screen),
  matching: find.text('COMING SOON'),
);

int _selectedIndex(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

int? _stackIndex(WidgetTester tester) =>
    tester.widget<IndexedStack>(find.byKey(AppShell.stackKey)).index;

Future<void> _openDestination(WidgetTester tester, String label) async {
  await tester.tap(_navLabel(label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('shows four destinations and starts on Home', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    expect(find.byType(NavigationDestination), findsNWidgets(4));
    expect(_navLabel('Home'), findsOneWidget);
    expect(_navLabel('Beard Styles'), findsOneWidget);
    expect(_navLabel('Shaving Guide'), findsOneWidget);
    expect(_navLabel('Profile'), findsOneWidget);

    expect(_visible(HomeScreen), findsOneWidget);
    expect(_visible(BeardStylesScreen), findsNothing);
    expect(_visible(ShavingGuideScreen), findsNothing);
    expect(_visible(ProfileScreen), findsNothing);
    expect(_selectedIndex(tester), 0);
    expect(_stackIndex(tester), 0);
  });

  testWidgets('all four screens are kept in the IndexedStack', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    // Present in the widget tree, regardless of which one is visible.
    expect(find.byType(HomeScreen, skipOffstage: false), findsOneWidget);
    expect(find.byType(BeardStylesScreen, skipOffstage: false), findsOneWidget);
    expect(
      find.byType(ShavingGuideScreen, skipOffstage: false),
      findsOneWidget,
    );
    expect(find.byType(ProfileScreen, skipOffstage: false), findsOneWidget);

    await _openDestination(tester, 'Profile');

    expect(find.byType(HomeScreen, skipOffstage: false), findsOneWidget);
    expect(find.byType(BeardStylesScreen, skipOffstage: false), findsOneWidget);
    expect(
      find.byType(ShavingGuideScreen, skipOffstage: false),
      findsOneWidget,
    );
    expect(find.byType(ProfileScreen, skipOffstage: false), findsOneWidget);
    expect(_visible(ProfileScreen), findsOneWidget);
  });

  testWidgets('Beard Styles destination shows its placeholder', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    await _openDestination(tester, 'Beard Styles');

    expect(_visible(BeardStylesScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);
    expect(_visible(ShavingGuideScreen), findsNothing);
    expect(_visible(ProfileScreen), findsNothing);
    expect(_comingSoonIn(BeardStylesScreen), findsOneWidget);
    expect(_selectedIndex(tester), 1);
    expect(_stackIndex(tester), 1);
  });

  testWidgets('Shaving Guide destination shows its placeholder', (
    tester,
  ) async {
    await tester.pumpWidget(const BeardAIApp());

    await _openDestination(tester, 'Shaving Guide');

    expect(_visible(ShavingGuideScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);
    expect(_visible(BeardStylesScreen), findsNothing);
    expect(_visible(ProfileScreen), findsNothing);
    expect(_comingSoonIn(ShavingGuideScreen), findsOneWidget);
    expect(_selectedIndex(tester), 2);
    expect(_stackIndex(tester), 2);
  });

  testWidgets('Profile destination shows its placeholder', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    await _openDestination(tester, 'Profile');

    expect(_visible(ProfileScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);
    expect(_visible(BeardStylesScreen), findsNothing);
    expect(_visible(ShavingGuideScreen), findsNothing);
    expect(_comingSoonIn(ProfileScreen), findsOneWidget);
    expect(_selectedIndex(tester), 3);
    expect(_stackIndex(tester), 3);
  });

  testWidgets('switching between destinations updates the visible screen', (
    tester,
  ) async {
    await tester.pumpWidget(const BeardAIApp());

    await _openDestination(tester, 'Beard Styles');
    expect(_visible(BeardStylesScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);

    await _openDestination(tester, 'Shaving Guide');
    expect(_visible(ShavingGuideScreen), findsOneWidget);
    expect(_visible(BeardStylesScreen), findsNothing);

    await _openDestination(tester, 'Profile');
    expect(_visible(ProfileScreen), findsOneWidget);
    expect(_visible(ShavingGuideScreen), findsNothing);

    await _openDestination(tester, 'Home');
    expect(_visible(HomeScreen), findsOneWidget);
    expect(_visible(ProfileScreen), findsNothing);
    expect(find.text('BEARD AI'), findsOneWidget);
    expect(_selectedIndex(tester), 0);
    expect(_stackIndex(tester), 0);
  });

  testWidgets('tabs keep their scroll position when switching', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    final homeScrollable = find.descendant(
      of: find.byType(HomeScreen),
      matching: find.byType(Scrollable),
    );
    double homeOffset() =>
        tester.state<ScrollableState>(homeScrollable).position.pixels;

    // Scroll the Home screen down to its feature cards.
    await tester.ensureVisible(find.text('Shaving guide'));
    await tester.pumpAndSettle();
    final scrolledOffset = homeOffset();
    expect(scrolledOffset, greaterThan(0));

    await _openDestination(tester, 'Profile');
    await _openDestination(tester, 'Home');

    expect(_visible(HomeScreen), findsOneWidget);
    expect(homeOffset(), scrolledOffset);
  });

  testWidgets('home Beard styles card opens Beard Styles', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    await tester.ensureVisible(find.text('Beard styles'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Beard styles'));
    await tester.pumpAndSettle();

    expect(_visible(BeardStylesScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);
    expect(_selectedIndex(tester), 1);
  });

  testWidgets('home Shaving guide card opens Shaving Guide', (tester) async {
    await tester.pumpWidget(const BeardAIApp());

    await tester.ensureVisible(find.text('Shaving guide'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Shaving guide'));
    await tester.pumpAndSettle();

    expect(_visible(ShavingGuideScreen), findsOneWidget);
    expect(_visible(HomeScreen), findsNothing);
    expect(_selectedIndex(tester), 2);
  });

  testWidgets(
    'all destinations render without layout errors on a small phone',
    (tester) async {
      tester.view.physicalSize = const Size(640, 1136);
      tester.view.devicePixelRatio = 2.0;
      addTearDown(tester.view.reset);

      await tester.pumpWidget(const BeardAIApp());
      expect(tester.takeException(), isNull);

      for (final label in [
        'Beard Styles',
        'Shaving Guide',
        'Profile',
        'Home',
      ]) {
        await _openDestination(tester, label);
        expect(
          tester.takeException(),
          isNull,
          reason: 'Layout error while opening: $label',
        );
      }
    },
  );
}
