import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:usa_trucker_mvp/main.dart';

void main() {
  testWidgets('home opens the income calculator', (tester) async {
    await tester.pumpWidget(const TruckerApp());

    expect(find.text('TruckStart USA'), findsOneWidget);
    await tester.tap(find.text('Рассчитать доход'));
    await tester.pumpAndSettle();

    expect(find.text('Расчёт дохода'), findsOneWidget);
    expect(find.text('Остаток до налогов'), findsOneWidget);
  });

  testWidgets('calculates gross income minus entered expenses',
      (tester) async {
    await tester.pumpWidget(const TruckerApp());
    await tester.tap(find.text('Рассчитать доход'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byKey(const ValueKey('rate-field')), '0.65');
    await tester.enterText(find.byKey(const ValueKey('miles-field')), '9000');
    await tester.enterText(
      find.byKey(const ValueKey('expenses-field')),
      '400',
    );
    await tester.pump();

    expect(find.text('\$5450.00'), findsOneWidget);
  });

  testWidgets('compares two offers using entered expenses', (tester) async {
    await tester.pumpWidget(const TruckerApp());
    await tester.tap(find.text('Сравнить предложения'));
    await tester.pumpAndSettle();

    await tester.enterText(
      find.byKey(const ValueKey('offer-a-rate')),
      '0.65',
    );
    await tester.enterText(
      find.byKey(const ValueKey('offer-a-miles')),
      '9000',
    );
    await tester.enterText(
      find.byKey(const ValueKey('offer-a-expenses')),
      '400',
    );
    await tester.enterText(
      find.byKey(const ValueKey('offer-b-rate')),
      '0.70',
    );
    await tester.enterText(
      find.byKey(const ValueKey('offer-b-miles')),
      '8000',
    );
    await tester.enterText(
      find.byKey(const ValueKey('offer-b-expenses')),
      '500',
    );
    await tester.tap(find.text('Сравнить'));
    await tester.pumpAndSettle();

    expect(find.text('\$5450.00'), findsOneWidget);
    expect(find.text('\$5100.00'), findsOneWidget);
    expect(find.text('Выше результат у предложения A'), findsOneWidget);
  });

  testWidgets('requires every comparison value', (tester) async {
    await tester.pumpWidget(const TruckerApp());
    await tester.tap(find.text('Сравнить предложения'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сравнить'));
    await tester.pumpAndSettle();

    expect(find.text('Введи число'), findsNWidgets(6));
    expect(find.text('Выше результат у предложения A'), findsNothing);
  });
}
