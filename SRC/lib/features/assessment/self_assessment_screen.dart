import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/progress_store.dart';

const _reflectionPrompts = <String>[
  'I feel comfortable asking a colleague for clarification.',
  'I can share a different opinion respectfully.',
  'I know how to communicate when I need more time.',
  'I feel aware of how my actions affect the team.',
];

class SelfAssessmentScreen extends StatefulWidget {
  const SelfAssessmentScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  State<SelfAssessmentScreen> createState() => _SelfAssessmentScreenState();
}

class _SelfAssessmentScreenState extends State<SelfAssessmentScreen> {
  final List<int?> _ratings = List<int?>.filled(
    _reflectionPrompts.length,
    null,
  );
  bool _saving = false;
  bool _complete = false;

  Future<void> _submit() async {
    if (_ratings.any((rating) => rating == null) || _saving) return;
    setState(() => _saving = true);
    final answers = <String, int>{
      for (var index = 0; index < _ratings.length; index++)
        'reflection_$index': _ratings[index]!,
    };
    try {
      await widget.store.completeAssessment(answers);
      if (mounted) {
        setState(() {
          _saving = false;
          _complete = true;
        });
      }
    } catch (error) {
      if (mounted) {
        setState(() => _saving = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not save your reflection: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_complete) {
      return _AssessmentResults(
        ratings: _ratings.cast<int>(),
        onDone: () => Navigator.of(context).pop(),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('A quick check-in')),
      body: PagePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const PillLabel('JUST FOR YOU'),
            const SizedBox(height: 16),
            Text(
              'How are things feeling at work?',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            const Text(
              'Choose what feels right today. This is a private reflection, '
              'not a test or a judgment.',
            ),
            const SizedBox(height: 22),
            ...List.generate(
              _reflectionPrompts.length,
              (index) => _RatingCard(
                prompt: _reflectionPrompts[index],
                selected: _ratings[index],
                onSelected: (value) => setState(() => _ratings[index] = value),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed:
                    _ratings.every((rating) => rating != null) && !_saving
                    ? _submit
                    : null,
                child: Text(_saving ? 'Saving…' : 'Save my check-in'),
              ),
            ),
            if (_ratings.any((rating) => rating == null))
              const Padding(
                padding: EdgeInsets.only(top: 10),
                child: Center(
                  child: Text(
                    'Select one response for each prompt.',
                    style: TextStyle(color: mutedColor, fontSize: 12),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _RatingCard extends StatelessWidget {
  const _RatingCard({
    required this.prompt,
    required this.selected,
    required this.onSelected,
  });

  final String prompt;
  final int? selected;
  final ValueChanged<int> onSelected;

  static const labels = ['Not yet', 'A little', 'Mostly', 'Very much'];

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(prompt, style: const TextStyle(color: inkColor, height: 1.4)),
            const SizedBox(height: 14),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: List.generate(
                labels.length,
                (index) => ChoiceChip(
                  label: Text(labels[index]),
                  selected: selected == index + 1,
                  onSelected: (_) => onSelected(index + 1),
                  selectedColor: const Color(0xFFDCEBE4),
                  labelStyle: TextStyle(
                    color: selected == index + 1 ? brandGreen : mutedColor,
                    fontWeight: selected == index + 1
                        ? FontWeight.w700
                        : FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AssessmentResults extends StatelessWidget {
  const _AssessmentResults({required this.ratings, required this.onDone});

  final List<int> ratings;
  final VoidCallback onDone;

  @override
  Widget build(BuildContext context) {
    final average = ratings.reduce((a, b) => a + b) / ratings.length;
    final message = average >= 3
        ? 'You have some strong foundations.'
        : 'Small steps can make work feel easier.';
    return Scaffold(
      appBar: AppBar(title: const Text('Your reflection')),
      body: PagePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Icon(Icons.spa_outlined, color: brandGreen, size: 44),
            const SizedBox(height: 20),
            Text(message, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 12),
            const Text(
              'Your answers are saved only on this device. Use this check-in '
              'as a starting point for the skills you would like to practice.',
            ),
            const SizedBox(height: 24),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Text(
                  'Reflection average: ${average.toStringAsFixed(1)} / 4',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onDone,
                child: const Text('Back to learning'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
