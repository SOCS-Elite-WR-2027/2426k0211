import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fresherforge/app.dart';
import 'package:fresherforge/data/learning_content.dart';
import 'package:fresherforge/data/progress_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('guest can enter the app and search workplace moments', (
    tester,
  ) async {
    _setPhoneSize(tester);
    SharedPreferences.setMockInitialValues({});
    final store = await ProgressStore.load();

    await tester.pumpWidget(FresherforgeApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('Continue as a learner'), findsOneWidget);
    await tester.ensureVisible(find.text('Continue as a learner'));
    await tester.tap(find.text('Continue as a learner'));
    await tester.pumpAndSettle();

    expect(find.text('Explore a skill'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.explore_outlined));
    await tester.pumpAndSettle();
    expect(find.text('Real-life situations'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'meeting');
    await tester.pumpAndSettle();
    expect(find.text('When you disagree in a meeting'), findsOneWidget);
    expect(find.text('You are running late'), findsOneWidget);
    expect(find.text('Using a shared workspace'), findsNothing);
  });

  testWidgets('learner can complete the quiz and save a score', (tester) async {
    _setPhoneSize(tester);
    SharedPreferences.setMockInitialValues({});
    final store = await ProgressStore.load();

    await tester.pumpWidget(FresherforgeApp(store: store));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue as a learner'));
    await tester.tap(find.text('Continue as a learner'));
    await tester.pumpAndSettle();

    final startQuiz = find.text('Take a 4-question etiquette quiz');
    await tester.ensureVisible(startQuiz);
    await tester.tap(startQuiz);
    await tester.pumpAndSettle();

    for (var index = 0; index < EtiquetteContent.quiz.length; index++) {
      final question = EtiquetteContent.quiz[index];
      final answer = find.text(question.options[question.correctIndex]);
      await tester.ensureVisible(answer);
      await tester.tap(answer);
      await tester.pumpAndSettle();

      final next = find.text(
        index == EtiquetteContent.quiz.length - 1
            ? 'See my results'
            : 'Next question',
      );
      await tester.ensureVisible(next);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(find.textContaining('4 of 4 questions correctly'), findsOneWidget);
    expect(store.completedQuizCount, 1);
    expect(store.latestQuizScore, 4);
  });
}

void _setPhoneSize(WidgetTester tester) {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
}
