import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:majdhomwork/main.dart';

void main() {
  testWidgets('التطبيق يعرض الصفحة الرئيسية للأفكار', (WidgetTester tester) async {
    // شغّل التطبيق
    await tester.pumpWidget(const IdeasApp());

    // تأكد من وجود عنوان التطبيق
    expect(find.text('مدونة أفكاري'), findsOneWidget);

    // تأكد من وجود أيقونة الإضافة (+)
    expect(find.byIcon(Icons.add), findsOneWidget);
  });
}
