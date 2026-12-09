import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';
import '../quiz/quiz_screen.dart';

class ScenarioScreen extends StatefulWidget {
  const ScenarioScreen({
    super.key,
    required this.scenario,
    required this.store,
  });

  final WorkplaceScenario scenario;
  final ProgressStore store;

  @override
  State<ScenarioScreen> createState() => _ScenarioScreenState();
}

class _ScenarioScreenState extends State<ScenarioScreen> {
  bool _isSaved = false;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!_initialized) {
      _isSaved = widget.store.savedScenarioIds.contains(widget.scenario.id);
      _initialized = true;
    }
  }

  Future<void> _toggleSave() async {
    try {
      await widget.store.toggleSavedScenario(widget.scenario.id);
      if (mounted) {
        setState(() {
          _isSaved = widget.store.savedScenarioIds.contains(widget.scenario.id);
        });
      }
    } catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update saved situations: $error')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final scenario = widget.scenario;
    final topic = EtiquetteContent.topicById(scenario.topicId);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Workplace moment'),
        actions: [
          IconButton(
            tooltip: _isSaved ? 'Remove saved scenario' : 'Save scenario',
            onPressed: _toggleSave,
            icon: Icon(
              _isSaved ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            ),
          ),
        ],
      ),
      body: PagePadding(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            PillLabel(topic.title),
            const SizedBox(height: 16),
            Text(
              scenario.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 22),
            _InfoPanel(
              title: 'The situation',
              content: scenario.situation,
              icon: Icons.lightbulb_outline_rounded,
              color: const Color(0xFFE8F0EA),
            ),
            const SizedBox(height: 18),
            _AdviceList(
              title: 'A thoughtful way to handle it',
              items: scenario.doList,
              icon: Icons.check_circle_outline_rounded,
              color: brandGreen,
              panelColor: const Color(0xFFEEF4EF),
            ),
            const SizedBox(height: 14),
            _AdviceList(
              title: 'Try to avoid',
              items: scenario.avoidList,
              icon: Icons.remove_circle_outline_rounded,
              color: const Color(0xFF9B5B42),
              panelColor: const Color(0xFFF9EEEA),
            ),
            const SizedBox(height: 18),
            _InfoPanel(
              title: 'Keep in mind',
              content: scenario.tip,
              icon: Icons.auto_awesome_outlined,
              color: const Color(0xFFF6EEDC),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => QuizScreen(store: widget.store),
                  ),
                ),
                icon: const Icon(Icons.bolt_rounded),
                label: const Text('Practice with a quick quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoPanel extends StatelessWidget {
  const _InfoPanel({
    required this.title,
    required this.content,
    required this.icon,
    required this.color,
  });

  final String title;
  final String content;
  final IconData icon;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: brandGreen),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
            ],
          ),
          const SizedBox(height: 10),
          Text(content, style: const TextStyle(height: 1.5)),
        ],
      ),
    );
  }
}

class _AdviceList extends StatelessWidget {
  const _AdviceList({
    required this.title,
    required this.items,
    required this.icon,
    required this.color,
    required this.panelColor,
  });

  final String title;
  final List<String> items;
  final IconData icon;
  final Color color;
  final Color panelColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: panelColor,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 12),
          ...items.map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 9),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(icon, color: color, size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(item, style: const TextStyle(height: 1.4)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
