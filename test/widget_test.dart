// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_protfolio/main.dart';

void main() {
  for (final entry in {
    'desktop': const Size(1440, 900),
    'tablet': const Size(768, 1024),
    'mobile': const Size(375, 812),
  }.entries) {
    testWidgets('PortfolioApp renders cleanly on ${entry.key}', (tester) async {
      tester.view.physicalSize = entry.value;
      tester.view.devicePixelRatio = 1.0;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      await tester.pumpWidget(const PortfolioApp());
      await tester.pump(const Duration(milliseconds: 100));

      expect(find.text('HARSHAL GUPTA'), findsWidgets);
      expect(find.text('WANTED'), findsWidgets);
      expect(find.text('Bounty Board'), findsOneWidget);
      expect(find.text('Send a Den Den Mushi'), findsOneWidget);
    });
  }
}
