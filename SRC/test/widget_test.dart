import 'package:flutter_test/flutter_test.dart';

import 'package:foodshare/main.dart';

void main() {
  testWidgets('shows the FoodShare sign-in screen', (tester) async {
    await tester.pumpWidget(const FoodShareApp());
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Sign in'), findsOneWidget);
    expect(find.text('FoodShare'), findsOneWidget);
  });
}
