import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shoplite/main.dart';

void main() {
  // Апп анх 0 тоотой эхэлж байгааг шалгах
  testWidgets('Сагс анх 0 ширхэгтэй байна', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    expect(find.text('0'), findsOneWidget);
    expect(find.text('Сагсанд байгаа бараа:'), findsOneWidget);
  });

  // Нэмэх товч ажиллаж байгааг шалгах
  testWidgets('Нэмэх товч сагсны тоог нэмнэ', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('1'), findsOneWidget);
  });

  // Хасах товч ажиллаж байгааг шалгах
  testWidgets('Хасах товч сагсны тоог хасна', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });

  // Тоо 0-ээс доош орохгүйг шалгах
  testWidgets('Сагсны тоо 0-ээс доош орохгүй', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    await tester.tap(find.byIcon(Icons.remove));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });

  // Refresh товч сагсыг хоосолж байгааг шалгах
  testWidgets('Refresh товч сагсыг 0 болгоно', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    await tester.tap(find.byTooltip('Сагсыг хоослох'));
    await tester.pump();

    expect(find.text('0'), findsOneWidget);
  });

  // 10 ширхэгээс илүү нэмэх боломжгүйг шалгах
  testWidgets('Сагсны дээд хэмжээ 10 байна', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopLiteApp());

    for (int i = 0; i < 10; i++) {
      await tester.tap(find.byIcon(Icons.add));
      await tester.pump();
    }

    expect(find.text('10'), findsOneWidget);

    expect(
      find.text('Нэг удаад 10-аас олон бараа захиалах боломжгүй'),
      findsOneWidget,
    );

    // 10 хүрсэн үед нэмэх товч идэвхгүй байна
    final FloatingActionButton addButton = tester.widget(
      find.ancestor(
        of: find.byIcon(Icons.add),
        matching: find.byType(FloatingActionButton),
      ),
    );

    expect(addButton.onPressed, isNull);
  });
}
