import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _questionIndex = 0;
  final List<int?> _answers = List<int?>.filled(
    EtiquetteContent.quiz.length,
    null,
  );
  bool _isSaving = false;
  bool _isFinished = false;
  int _score = 0;

  Future<void> _continue() async {
    if (_isSaving) return;
    if (_questionIndex < EtiquetteContent.quiz.length - 1) {
      setState(() => _questionIndex++);
      return;
    }

    final score = List<int>.generate(
      EtiquetteContent.quiz.length,
      (index) =>
          _answers[index] == EtiquetteContent.quiz[index].correctIndex ? 1 : 0,
    ).fold(0, (total, value) => total + value);
    setState(() => _isSaving = true);
    try {
      await widget.store.completeQuiz(quizId: 'workplace_basics', score: score);
      if (mounted) {
        setState(() {
          _score = score;
          _isFinished = true;
          _isSaving = false;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() => _isSaving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save your quiz progress: $error')),
        );
      }
    }
  }

  void _restart() {
    setState(() {
      _questionIndex = 0;
      _isFinished = false;
      _score = 0;
      for (var index = 0; index < _answers.length; index++) {
        _answers[index] = null;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_isFinished) {
      return _QuizResults(
        score: _score,
        total: EtiquetteContent.quiz.length,
        onRestart: _restart,
        onDone: () => Navigator.of(context).pop(),
      );
    }

    final question = EtiquetteContent.quiz[_questionIndex];
    final selected = _answers[_questionIndex];
    final answered = selected != null;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quick etiquette quiz'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).maybePop(),
            child: const Text('Exit'),
          ),
        ],
      ),
      body: PagePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value:
                          (_questionIndex + 1) / EtiquetteContent.quiz.length,
                      minHeight: 8,
                      backgroundColor: const Color(0xFFE5E8E1),
                      color: brandGreen,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Text(
                  '${_questionIndex + 1} of ${EtiquetteContent.quiz.length}',
                  style: const TextStyle(
                    color: mutedColor,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 28),
            const PillLabel('PRACTICE, NOT PERFECTION'),
            const SizedBox(height: 18),
            Text(
              question.prompt,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 22),
            ...List.generate(
              question.options.length,
              (index) => Padding(
                padding: const EdgeInsets.only(bottom: 11),
                child: _AnswerOption(
                  text: question.options[index],
                  selected: selected == index,
                  isCorrect: answered && index == question.correctIndex,
                  isWrong: selected == index && index != question.correctIndex,
                  onTap: answered
                      ? null
                      : () => setState(() => _answers[_questionIndex] = index),
                ),
              ),
            ),
            if (answered) ...[
              const SizedBox(height: 8),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: selected == question.correctIndex
                      ? const Color(0xFFE8F0EA)
                      : const Color(0xFFF6EEDC),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(
                  question.explanation,
                  style: const TextStyle(height: 1.45),
                ),
              ),
            ],
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: answered && !_isSaving ? _continue : null,
                child: Text(
                  _isSaving
                      ? 'Saving your progress…'
                      : _questionIndex == EtiquetteContent.quiz.length - 1
                      ? 'See my results'
                      : 'Next question',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AnswerOption extends StatelessWidget {
  const _AnswerOption({
    required this.text,
    required this.selected,
    required this.isCorrect,
    required this.isWrong,
    required this.onTap,
  });

  final String text;
  final bool selected;
  final bool isCorrect;
  final bool isWrong;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderColor = isCorrect
        ? brandGreen
        : isWrong
        ? const Color(0xFFB05D45)
        : selected
        ? brandGreen
        : const Color(0xFFE5E8E1);
    return Material(
      color: isCorrect
          ? const Color(0xFFEEF4EF)
          : isWrong
          ? const Color(0xFFFAF0ED)
          : Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: borderColor, width: selected ? 1.5 : 1),
          ),
          child: Row(
            children: [
              Icon(
                isCorrect
                    ? Icons.check_circle_rounded
                    : isWrong
                    ? Icons.cancel_rounded
                    : selected
                    ? Icons.radio_button_checked_rounded
                    : Icons.radio_button_off_rounded,
                color: isCorrect
                    ? brandGreen
                    : isWrong
                    ? const Color(0xFFB05D45)
                    : mutedColor,
                size: 20,
              ),
              const SizedBox(width: 12),
              Expanded(child: Text(text, style: const TextStyle(height: 1.4))),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuizResults extends StatelessWidget {
  const _QuizResults({
    required this.score,
    required this.total,
    required this.onRestart,
    required this.onDone,
  });

  final int score;
  final int total;
  final VoidCallback onRestart;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final percentage = score / total;
    final message = percentage == 1
        ? 'Thoughtful work!'
        : percentage >= 0.5
        ? 'You’re building good habits.'
        : 'Every try is a useful start.';

    return Scaffold(
      appBar: AppBar(title: const Text('Your quiz results')),
      body: PagePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 72,
              height: 72,
              decoration: BoxDecoration(
                color: const Color(0xFFE3EEE7),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.emoji_events_outlined, color: brandGreen),
            ),
            const SizedBox(height: 24),
            Text(message, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 10),
            Text(
              'You answered $score of $total questions correctly. '
              'The explanations are here whenever you want to practice again.',
            ),
            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Text(
                    '$score / $total',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'Learning is about thoughtful choices, not a perfect score.',
                      style: TextStyle(color: mutedColor),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onDone,
                child: const Text('Back to learning'),
              ),
            ),
            Center(
              child: TextButton(
                onPressed: onRestart,
                child: const Text('Try the quiz again'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
