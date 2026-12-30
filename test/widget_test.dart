import 'package:artgallery/pages/dashboard_pages.dart';
import 'package:artgallery/pages/signup_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Widget createDashboard() {
    return const MaterialApp(home: DashboardPage());
  }

  testWidgets('dashboard shows the gallery home and bottom navigation', (
    tester,
  ) async {
    await tester.pumpWidget(createDashboard());

    expect(find.text('AGMS Mobile'), findsOneWidget);
    expect(find.text('Welcome to AGMS Mobile'), findsOneWidget);
    expect(find.text('Earthy Textures'), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);

    final bottomNavigationBar = tester.widget<BottomNavigationBar>(
      find.byType(BottomNavigationBar),
    );
    expect(bottomNavigationBar.items.map((item) => item.label).toList(), [
      'Home',
      'Exhibitions',
      'Explore',
      'Profile',
    ]);

    await tester.tap(find.byIcon(Icons.inventory_2_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Exhibitions'), findsNWidgets(2));
    expect(find.text('Modern Canvas 2027'), findsOneWidget);
    expect(
      find.text(
        'Open showcase of graduating student works in oil, acrylic, and sculpture.',
      ),
      findsOneWidget,
    );
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();
    expect(find.text('Explore Artworks'), findsOneWidget);
    expect(find.text('Monsoon Reflections'), findsOneWidget);
    expect(find.text('NPR 74,000'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Alex Maharjan'), findsOneWidget);
    expect(find.text('alex.maharjan@example.com'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets('signup asks for first and last name separately', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: SignupPage()));

    expect(find.text('First Name'), findsOneWidget);
    expect(find.text('Last Name'), findsOneWidget);
    expect(find.text('Enter your first name'), findsOneWidget);
    expect(find.text('Enter your last name'), findsOneWidget);
    expect(find.text('Full Name'), findsNothing);
  });

  testWidgets('exhibitions switch between upcoming and past and allow RSVP', (
    tester,
  ) async {
    await tester.pumpWidget(createDashboard());
    await tester.tap(find.byIcon(Icons.inventory_2_outlined));
    await tester.pumpAndSettle();

    expect(find.text('Light & Shadow Studies'), findsOneWidget);
    await tester.tap(find.text('RSVP').first);
    await tester.pumpAndSettle();
    expect(find.text("RSVP'd"), findsOneWidget);

    await tester.tap(find.text('Past'));
    await tester.pumpAndSettle();
    expect(find.text('Between Light & Form'), findsOneWidget);
    expect(find.text('Light & Shadow Studies'), findsNothing);
  });

  testWidgets('search filters the artwork list', (tester) async {
    await tester.pumpWidget(createDashboard());

    await tester.enterText(find.byType(TextField).first, 'Serenade');
    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();

    expect(find.text('Serenade in Clay'), findsOneWidget);
    expect(find.text('Earthy Textures'), findsNothing);
  });
}
