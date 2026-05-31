// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ch11/main.dart';

void main() {
  testWidgets('App initializes correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const NetworkLabApp());

    expect(find.text('📁 文件操作与网络请求实验室'), findsOneWidget);
    expect(find.text('实验一：文件操作'), findsOneWidget);
    expect(find.text('实验二：Dio HTTP请求'), findsOneWidget);
    expect(find.text('实验三：WebSocket'), findsOneWidget);
    expect(find.text('实验四：JSON转Model'), findsOneWidget);
    expect(find.text('实验五：HttpClient'), findsOneWidget);
  });
}