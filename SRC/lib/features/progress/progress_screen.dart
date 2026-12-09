import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';
import '../scenario/scenario_screen.dart';
import '../scenario/scenario_tile.dart';

class ProgressScreen extends StatelessWidget {
  const ProgressScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  Widget build(BuildContext context) {
    final savedScenarios = EtiquetteContent.scenarios
        .where((scenario) => store.savedScenarioIds.contains(scenario.id))
        .toList();

    return PagePadding(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Your progress',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          const Text('A record of the practice you have done on this device.'),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: _ProgressMetric(
                  label: 'Quizzes completed',
                  value: '${store.completedQuizCount}',
                  icon: Icons.task_alt_rounded,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _ProgressMetric(
                  label: 'Check-ins',
                  value: '${store.assessmentCount}',
                  icon: Icons.spa_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _ProgressMetric(
            label: 'Latest quiz score',
            value: store.completedQuizCount == 0
                ? 'Not yet taken'
                : '${store.latestQuizScore} / ${EtiquetteContent.quiz.length}',
            icon: Icons.bolt_rounded,
            fullWidth: true,
          ),
          const SizedBox(height: 26),
          const SectionHeading('Skills to explore'),
          ...EtiquetteContent.topics.map(
            (topic) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: topic.color,
                        child: Icon(topic.icon, color: brandGreen),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              topic.title,
                              style: const TextStyle(
                                color: inkColor,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${topic.scenarioIds.length} practical situations',
                              style: const TextStyle(
                                color: mutedColor,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.auto_awesome_outlined,
                        color: Color(0xFF8A7651),
                        size: 19,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          const SectionHeading('Saved for later'),
          if (savedScenarios.isEmpty)
            const _EmptySavedState()
          else
            ...savedScenarios.map(
              (scenario) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ScenarioTile(
                  scenario: scenario,
                  isSaved: true,
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          ScenarioScreen(scenario: scenario, store: store),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _ProgressMetric extends StatelessWidget {
  const _ProgressMetric({
    required this.label,
    required this.value,
    required this.icon,
    this.fullWidth = false,
  });

  final String label;
  final String value;
  final IconData icon;
  final bool fullWidth;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: fullWidth ? double.infinity : null,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFFE9EAE4)),
      ),
      child: Row(
        children: [
          Icon(icon, color: brandGreen),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(value, style: Theme.of(context).textTheme.titleLarge),
                Text(label, style: const TextStyle(color: mutedColor)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptySavedState extends StatelessWidget {
  const _EmptySavedState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F0EA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Text(
        'Save a situation you want to revisit and it will appear here.',
        style: TextStyle(color: brandGreen),
      ),
    );
  }
}
