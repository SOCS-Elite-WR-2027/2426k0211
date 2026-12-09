import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';
import '../scenario/scenario_screen.dart';
import '../scenario/scenario_tile.dart';

class ExploreScreen extends StatefulWidget {
  const ExploreScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  State<ExploreScreen> createState() => _ExploreScreenState();
}

class _ExploreScreenState extends State<ExploreScreen> {
  final _searchController = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final scenarios = EtiquetteContent.scenarios.where((scenario) {
      if (query.isEmpty) return true;
      final topic = EtiquetteContent.topicById(scenario.topicId);
      return scenario.title.toLowerCase().contains(query) ||
          scenario.summary.toLowerCase().contains(query) ||
          topic.title.toLowerCase().contains(query);
    }).toList();

    return PagePadding(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Explore', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 8),
          const Text('Practical ideas for the moments that make up a workday.'),
          const SizedBox(height: 20),
          TextField(
            controller: _searchController,
            onChanged: (value) => setState(() => _query = value),
            decoration: InputDecoration(
              hintText: 'Search topics or situations',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: _query.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () {
                        _searchController.clear();
                        setState(() => _query = '');
                      },
                      icon: const Icon(Icons.close_rounded),
                    ),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE9EAE4)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16),
                borderSide: const BorderSide(color: Color(0xFFE9EAE4)),
              ),
            ),
          ),
          const SizedBox(height: 24),
          const SectionHeading('Skills to build'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: EtiquetteContent.topics
                .map(
                  (topic) =>
                      PillLabel('${topic.title} · ${topic.scenarioIds.length}'),
                )
                .toList(),
          ),
          const SizedBox(height: 24),
          SectionHeading(
            query.isEmpty ? 'Real-life situations' : 'Search results',
          ),
          if (scenarios.isEmpty)
            const _NoResults()
          else
            ...scenarios.map(
              (scenario) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: ScenarioTile(
                  scenario: scenario,
                  isSaved: widget.store.savedScenarioIds.contains(scenario.id),
                  onTap: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => ScenarioScreen(
                        scenario: scenario,
                        store: widget.store,
                      ),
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

class _NoResults extends StatelessWidget {
  const _NoResults();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: const Column(
        children: [
          Icon(Icons.search_off_rounded, color: mutedColor, size: 30),
          SizedBox(height: 10),
          Text(
            'No situations found. Try a different search.',
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
