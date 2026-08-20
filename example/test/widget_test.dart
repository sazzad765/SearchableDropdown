import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:searchable_dropdown_form_field_example/main.dart';

void main() {
  testWidgets('renders the searchable dropdown example', (tester) async {
    await tester.pumpWidget(const ExampleApp());

    expect(find.text('Searchable dropdown'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.text('Paginated country'), findsOneWidget);
    expect(find.text('Submit'), findsOneWidget);

    await tester.tap(find.byType(InkWell).first);
    await tester.pumpAndSettle();

    expect(find.text('Type a country name'), findsOneWidget);
    expect(find.byIcon(Icons.travel_explore), findsOneWidget);
  });

  testWidgets('loads additional pages in the bottom-sheet example', (
    tester,
  ) async {
    await tester.pumpWidget(const ExampleApp());

    await tester.tap(find.byType(InkWell).at(1));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Remote country 1'), findsOneWidget);

    await tester.drag(find.byType(ListView).last, const Offset(0, -600));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pump();

    expect(find.text('Remote country 13'), findsOneWidget);
  });
}
