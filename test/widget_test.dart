import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:orvo/app/app.dart';

Future<void> signIn(WidgetTester tester, String password) async {
  await tester.pumpWidget(const ProviderScope(child: OrvoApp()));
  await tester.pumpAndSettle();
  await tester.enterText(find.byKey(const Key('email')), 'ama@example.com');
  await tester.enterText(find.byKey(const Key('password')), password);
  await tester.tap(find.byType(FilledButton));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('valid details open the home screen', (tester) async {
    await signIn(tester, 'long-enough');
    expect(find.text('Signed in as ama@example.com'), findsOneWidget);
  });

  testWidgets('rejected details show an error', (tester) async {
    await signIn(tester, 'short');
    expect(find.text('Email or password is incorrect.'), findsOneWidget);
  });
}
