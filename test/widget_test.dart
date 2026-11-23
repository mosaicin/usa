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
}
