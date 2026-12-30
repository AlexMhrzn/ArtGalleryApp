import 'package:artgallery/pages/dashboard_pages.dart';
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

    await tester.tap(find.byIcon(Icons.inventory_2_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Exhibitions'), findsNWidgets(2));
    expect(find.text('Modern Canvas 2025'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Gallery User'), findsOneWidget);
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
