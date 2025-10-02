import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:riverpod_widget_counter/presentation/pages/counter_page.dart';
import 'package:riverpod_widget_counter/presentation/providers/counter_provider.dart';
import 'package:riverpod_widget_counter/presentation/providers/theme_provider.dart';

void main() {
  testWidgets('Validate initial state in page.', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          counterProvider.overrideWith((ref) => 7),
          themeNotifierProvider.overrideWith((ref) => ThemeNotifier()),
        ],
        child: MaterialApp(home: const CounterPage()),
      ),
    );

    final element = find.text('Press the counter to increment o reduce');

    expect(element, findsOneWidget);
  });

  testWidgets('Validate buttons in initial page', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          counterProvider.overrideWith((ref) => 7),
          themeNotifierProvider.overrideWith((ref) => ThemeNotifier()),
        ],
        child: MaterialApp(home: const CounterPage()),
      ),
    );

    final element = find.text('7');

    expect(element, findsOneWidget);
  });
  testWidgets('Validate pressing increment button', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          counterProvider.overrideWith((ref) => 7),
          themeNotifierProvider.overrideWith((ref) => ThemeNotifier()),
        ],
        child: MaterialApp(home: const CounterPage()),
      ),
    );

    final element = find.byWidgetPredicate(
      (element) =>
          element is FloatingActionButton &&
          (element.child as Icon).icon == Icons.add,
    );

    await tester.tap(element);
    await tester.pumpAndSettle();

    final element2 = find.text('8');

    expect(element, findsOneWidget);
    expect(element2, findsOneWidget);
  });
}
