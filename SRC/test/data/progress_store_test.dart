import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:fresherforge/data/progress_store.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'learning profile and progress persist between store instances',
    () async {
      SharedPreferences.setMockInitialValues({});
      final firstStore = await ProgressStore.load();

      await firstStore.markEntered();
      await firstStore.updateDisplayName('Avery');
      await firstStore.toggleSavedScenario('meeting-voice');
      await firstStore.completeQuiz(quizId: 'workplace_basics', score: 3);
      await firstStore.completeQuiz(quizId: 'workplace_basics', score: 2);
      await firstStore.completeAssessment({'reflection_0': 4});
      await firstStore.setNotificationsEnabled(false);

      final restoredStore = await ProgressStore.load();

      expect(restoredStore.hasEntered, isTrue);
      expect(restoredStore.displayName, 'Avery');
      expect(restoredStore.savedScenarioIds, contains('meeting-voice'));
      expect(restoredStore.completedQuizCount, 1);
      expect(restoredStore.latestQuizScore, 2);
      expect(restoredStore.assessmentCount, 1);
      expect(restoredStore.latestAssessment['reflection_0'], 4);
      expect(restoredStore.notificationsEnabled, isFalse);

      firstStore.dispose();
      restoredStore.dispose();
    },
  );
}
