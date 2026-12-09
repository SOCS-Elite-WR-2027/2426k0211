import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';

class ScenarioTile extends StatelessWidget {
  const ScenarioTile({
    super.key,
    required this.scenario,
    required this.isSaved,
    required this.onTap,
  });

  final WorkplaceScenario scenario;
  final bool isSaved;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final topic = EtiquetteContent.topicById(scenario.topicId);
    return Card(
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: topic.color,
          child: Icon(topic.icon, color: brandGreen),
        ),
        title: Text(
          scenario.title,
          style: const TextStyle(color: inkColor, fontWeight: FontWeight.w700),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            scenario.summary,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        trailing: Icon(
          isSaved ? Icons.bookmark_rounded : Icons.arrow_forward_rounded,
          color: isSaved ? brandGreen : mutedColor,
          size: 20,
        ),
      ),
    );
  }
}
