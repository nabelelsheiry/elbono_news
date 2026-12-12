import 'package:elbono_news/core/healpers/app_themer.dart';
import 'package:elbono_news/features/category/view/category_screen.dart';
import 'package:elbono_news/features/category/widgets/category_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('HomeScreen renders app bar, greeting, and alternating category cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppThemer.light,
        darkTheme: AppThemer.dark,
        themeMode: ThemeMode.dark,
        home: const HomeScreen(),
      ),
    );

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Good Morning\nHere is Some News For You'), findsOneWidget);
    expect(find.byIcon(Icons.search), findsOneWidget);
    expect(find.byIcon(Icons.menu), findsOneWidget);

    expect(find.text('General'), findsOneWidget);
    expect(find.text('Business'), findsOneWidget);
    expect(find.text('Sports'), findsOneWidget);
    expect(find.byType(CategoryWidget), findsWidgets);

    // Even index (General, index 0): text block is on the right side of the card.
    final generalCenter = tester.getCenter(find.text('General'));
    final generalCardCenter = tester.getCenter(find.byType(CategoryWidget).at(0));
    expect(generalCenter.dx, greaterThan(generalCardCenter.dx));

    // Odd index (Business, index 1): text block is on the left side of the card.
    final businessCenter = tester.getCenter(find.text('Business'));
    final businessCardCenter = tester.getCenter(find.byType(CategoryWidget).at(1));
    expect(businessCenter.dx, lessThan(businessCardCenter.dx));

    // Verify pill direction: General has "View All" to the left of the arrow icon;
    // Business has the arrow icon to the left of "View All".
    final viewAllTexts = find.text('View All');
    final arrowIcons = find.byIcon(Icons.arrow_forward_ios);
    expect(
      tester.getCenter(viewAllTexts.at(0)).dx,
      lessThan(tester.getCenter(arrowIcons.at(0)).dx),
    );
    expect(
      tester.getCenter(arrowIcons.at(1)).dx,
      lessThan(tester.getCenter(viewAllTexts.at(1)).dx),
    );
  });
}
