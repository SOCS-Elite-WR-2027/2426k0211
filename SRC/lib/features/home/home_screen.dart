import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';
import '../assessment/self_assessment_screen.dart';
import '../quiz/quiz_screen.dart';
import '../scenario/scenario_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.store, required this.onExplore});

  final ProgressStore store;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final featured = EtiquetteContent.scenarios.first;
    return PagePadding(
      bottom: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'FRESHERFORGE',
                      style: TextStyle(
                        color: brandGreen,
                        fontSize: 12,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'A little better,\\nevery workday.',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                  ],
                ),
              ),
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7E0F2),
                  borderRadius: BorderRadius.circular(18),
                ),
                child: const Icon(
                  Icons.waving_hand_outlined,
                  color: brandGreen,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: brandGreen,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const PillLabel(
                  'TODAY’S MOMENT',
                  color: Color(0xFF2E6256),
                  foreground: Colors.white,
                ),
                const SizedBox(height: 16),
                Text(
                  featured.title,
                  style: Theme.of(context).textTheme.titleLarge
                      ?.copyWith(color: Colors.white, fontSize: 22),
                ),
                const SizedBox(height: 8),
                Text(
                  featured.summary,
                  style: const TextStyle(
                    color: Color(0xFFD8E5DF),
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 20),
                OutlinedButton(
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          ScenarioScreen(scenario: featured, store: store),
                    ),
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Color(0xFF91B7A8)),
                    minimumSize: const Size(0, 46),
                  ),
                  child: const Text('Explore this situation'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 26),
          const SectionHeading('Your learning, so far'),
          Row(
            children: [
              Expanded(
                child: _SummaryCard(
                  icon: Icons.task_alt_rounded,
                  value: '${store.completedQuizCount}',
                  label: 'quizzes done',
                  tint: const Color(0xFFE3EEE7),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _SummaryCard(
                  icon: Icons.bookmark_border_rounded,
                  value: '${store.savedScenarioIds.length}',
                  label: 'saved moments',
                  tint: const Color(0xFFF4EBD8),
                ),
              ),
            ],
          ),
          const SizedBox(height: 26),
          SectionHeading(
            'Explore a skill',
            action: 'See all',
            onAction: onExplore,
          ),
          ...EtiquetteContent.topics
              .take(3)
              .map(
                (topic) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _TopicPreview(topic: topic, onTap: onExplore),
                ),
              ),
          const SizedBox(height: 14),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Icon(
                    Icons.self_improvement_outlined,
                    color: brandGreen,
                  ),
                  const SizedBox(width: 14),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Check in with yourself',
                          style: TextStyle(
                            color: inkColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'A short, private confidence check.',
                          style: TextStyle(color: mutedColor, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Start self-assessment',
                    onPressed: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => SelfAssessmentScreen(store: store),
                      ),
                    ),
                    icon: const Icon(Icons.arrow_forward_rounded),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          OutlinedButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => QuizScreen(store: store)),
            ),
            icon: const Icon(Icons.bolt_rounded),
            label: const Text('Take a 4-question etiquette quiz'),
          ),
        ],
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.tint,
  });

  final IconData icon;
  final String value;
  final String label;
  final Color tint;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: tint,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: brandGreen, size: 20),
          const SizedBox(height: 12),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 2),
          Text(label, style: const TextStyle(color: mutedColor, fontSize: 12)),
        ],
      ),
    );
  }
}

class _TopicPreview extends StatelessWidget {
  const _TopicPreview({required this.topic, required this.onTap});

  final EtiquetteTopic topic;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        onTap: onTap,
        leading: CircleAvatar(
          backgroundColor: topic.color,
          child: Icon(topic.icon, color: brandGreen),
        ),
        title: Text(topic.title, style: const TextStyle(color: inkColor)),
        subtitle: Text(
          topic.subtitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
