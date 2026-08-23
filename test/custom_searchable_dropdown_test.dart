import 'package:searchable_dropdown_form_field/searchable_dropdown_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Country {
  const _Country(this.id);

  final int id;
}

void main() {
  const items = [
    DropdownItem(label: 'Bangladesh', value: 'BD'),
    DropdownItem(label: 'India', value: 'IN'),
    DropdownItem(label: 'Nepal', value: 'NP'),
  ];

  test('async constructor requires exactly one loader', () {
    expect(
      () => CustomSearchableDropdown<String>.async(),
      throwsArgumentError,
    );
    expect(
      () => CustomSearchableDropdown<String>.async(
        asyncItemsLoader: (query) async => const [],
        asyncPageLoader: (query, page) async => const [],
      ),
      throwsArgumentError,
    );
  });

  testWidgets('searches and selects an item', (tester) async {
    String? selected;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => CustomSearchableDropdown<String>(
              value: selected,
              hintText: 'Country',
              items: items,
              onChanged: (value) => setState(() => selected = value),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Nep');
    await tester.pump();

    expect(find.text('Bangladesh'), findsNothing);
    expect(find.text('Nepal'), findsOneWidget);

    await tester.tap(find.text('Nepal'));
    await tester.pumpAndSettle();
    expect(selected, 'NP');
    expect(find.text('Nepal'), findsOneWidget);
  });

  testWidgets('shows validation error', (tester) async {
    final key = GlobalKey<FormState>();
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: Form(
            key: key,
            child: CustomSearchableDropdown<String>(
              items: items,
              validator: (value) => value == null ? 'Required' : null,
            ),
          ),
        ),
      ),
    );

    key.currentState!.validate();
    await tester.pump();
    expect(find.text('Required'), findsOneWidget);
  });

  testWidgets('does not open when disabled', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: items,
            hintText: 'Country',
            enabled: false,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell), warnIfMissed: false);
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsNothing);
  });

  testWidgets('supports a custom search matcher', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: items,
            searchMatcher: (item, query) => item.value == query,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'NP');
    await tester.pump();

    expect(find.text('Nepal'), findsOneWidget);
    expect(find.text('India'), findsNothing);
  });

  testWidgets('clears the selected value', (tester) async {
    String? selected = 'NP';
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: StatefulBuilder(
            builder: (context, setState) => CustomSearchableDropdown<String>(
              value: selected,
              items: items,
              hintText: 'Country',
              showClearButton: true,
              onChanged: (value) => setState(() => selected = value),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.byTooltip('Clear selection'));
    await tester.pump();

    expect(selected, isNull);
    expect(find.text('Country'), findsOneWidget);
  });

  testWidgets('uses custom equality and marks the selected item', (
    tester,
  ) async {
    const selected = _Country(2);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<_Country>(
            value: selected,
            items: const [
              DropdownItem(label: 'One', value: _Country(1)),
              DropdownItem(label: 'Two', value: _Country(2)),
            ],
            valueEquals: (first, second) => first.id == second.id,
          ),
        ),
      ),
    );

    expect(find.text('Two'), findsOneWidget);
    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.check), findsOneWidget);
  });

  testWidgets('loads debounced results in a bottom sheet', (tester) async {
    final queries = <String>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>.async(
            popupMode: DropdownPopupMode.bottomSheet,
            searchDebounceDuration: const Duration(milliseconds: 100),
            asyncItemsLoader: (query) async {
              queries.add(query);
              return query == 'Nep'
                  ? const [DropdownItem(label: 'Nepal', value: 'NP')]
                  : const [];
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pump();
    await tester.pump();
    expect(find.byType(BottomSheet), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'Nep');
    await tester.pump(const Duration(milliseconds: 99));
    expect(queries, ['']);
    await tester.pump(const Duration(milliseconds: 1));
    await tester.pump();

    expect(queries, ['', 'Nep']);
    expect(find.text('Nepal'), findsOneWidget);

    await tester.tap(find.text('Nepal'));
    await tester.pumpAndSettle();

    expect(find.byType(BottomSheet), findsNothing);
    expect(find.text('Nepal'), findsOneWidget);
  });

  testWidgets('supports keyboard navigation and selection', (tester) async {
    String? selected;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: items,
            onChanged: (value) => selected = value,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.arrowDown);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pumpAndSettle();

    expect(selected, 'BD');
    expect(find.text('Bangladesh'), findsOneWidget);
  });

  testWidgets('renders custom list separators and padding', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: items,
            listPadding: const EdgeInsets.all(8),
            separatorBuilder: (context, index) => const Divider(),
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    expect(find.byType(Divider), findsNWidgets(2));
  });

  testWidgets('retries an asynchronous loading error', (tester) async {
    var attempts = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: const [],
            asyncItemsLoader: (query) async {
              attempts++;
              if (attempts == 1) throw Exception('Offline');
              return const [DropdownItem(label: 'Nepal', value: 'NP')];
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();
    expect(attempts, 2);
    expect(find.text('Nepal'), findsOneWidget);
  });

  testWidgets('loads additional pages near the end of the list', (
    tester,
  ) async {
    final pages = <int>[];
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<int>.async(
            paginationTriggerDistance: 50,
            asyncPageLoader: (query, page) async {
              pages.add(page);
              if (page == 1) {
                return List.generate(
                  20,
                  (index) => DropdownItem(
                    label: 'Item $index',
                    value: index,
                  ),
                );
              }
              if (page == 2) {
                return const [DropdownItem(label: 'Last item', value: 20)];
              }
              return const [];
            },
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();

    expect(pages, containsAllInOrder([1, 2]));
    expect(find.text('Last item'), findsOneWidget);
  });

  testWidgets('bottom sheet stays usable above the keyboard', (tester) async {
    addTearDown(tester.view.resetViewInsets);
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CustomSearchableDropdown<String>(
            items: items,
            popupMode: DropdownPopupMode.bottomSheet,
          ),
        ),
      ),
    );

    await tester.tap(find.byType(InkWell));
    await tester.pumpAndSettle();
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    expect(find.byType(TextField), findsOneWidget);
  });
}
