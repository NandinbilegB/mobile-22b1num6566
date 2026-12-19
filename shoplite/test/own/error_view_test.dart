import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/widgets/error_view.dart';

Future<void> _pump(WidgetTester tester, {VoidCallback? onRetry}) {
  return tester.pumpWidget(
    MaterialApp(
      home: Scaffold(
        body: ErrorView(message: 'Сүлжээний алдаа', onRetry: onRetry),
      ),
    ),
  );
}

void main() {
  testWidgets('ErrorView: «Дахин оролдох» дарахад onRetry дуудагдана', (
    tester,
  ) async {
    var retried = 0;
    await _pump(tester, onRetry: () => retried++);

    expect(find.text('Сүлжээний алдаа'), findsOneWidget);
    await tester.tap(find.text('Дахин оролдох'));
    await tester.pump();

    expect(retried, 1);
  });

  testWidgets('ErrorView: onRetry өгөөгүй бол товч харагдахгүй', (
    tester,
  ) async {
    await _pump(tester);

    expect(find.text('Дахин оролдох'), findsNothing);
  });
}
