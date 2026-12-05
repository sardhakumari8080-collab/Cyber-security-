import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:safe_ui_showcase/main.dart';

void main() {
  testWidgets('App boots on the Customer Profile screen', (tester) async {
    await tester.pumpWidget(const CentralUIApp());
    expect(find.text('Customer Profile'), findsOneWidget);
    expect(find.text('CONTINUE'), findsWidgets);
  });
}
