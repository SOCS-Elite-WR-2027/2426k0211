import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/learning_content.dart';
import '../../data/progress_store.dart';
import '../scenario/scenario_screen.dart';
import 'support_screens.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key, required this.store});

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
          Text('Profile', style: Theme.of(context).textTheme.headlineSmall),
          const SizedBox(height: 18),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const CircleAvatar(
                    radius: 27,
                    backgroundColor: Color(0xFFE3EEE7),
                    child: Icon(
                      Icons.person_outline_rounded,
                      color: brandGreen,
                      size: 28,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          store.displayName,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Guest learner · stored on this device',
                          style: TextStyle(color: mutedColor, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit name',
                    onPressed: () => _editName(context, store),
                    icon: const Icon(Icons.edit_outlined),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: ListTile(
              leading: const Icon(Icons.bookmark_border_rounded),
              title: const Text('Saved situations'),
              subtitle: Text('${savedScenarios.length} saved to revisit'),
              trailing: const Icon(Icons.chevron_right_rounded),
              onTap: () => _showSaved(context, store, savedScenarios),
            ),
          ),
          const SizedBox(height: 22),
          const SectionHeading('Preferences'),
          _ProfileAction(
            icon: Icons.notifications_none_rounded,
            title: 'Notifications',
            subtitle: 'Local reminder preference',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => NotificationsScreen(store: store),
              ),
            ),
          ),
          _ProfileAction(
            icon: Icons.tune_rounded,
            title: 'Settings',
            subtitle: 'Learning and privacy preferences',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => SettingsScreen(store: store),
              ),
            ),
          ),
          _ProfileAction(
            icon: Icons.info_outline_rounded,
            title: 'About Fresherforge',
            subtitle: 'What this app is for',
            onTap: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AboutScreen()),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'This version works without an account. Sign-in and cloud sync '
            'are not configured.',
            style: TextStyle(color: mutedColor, fontSize: 12, height: 1.5),
          ),
        ],
      ),
    );
  }

  Future<void> _editName(BuildContext context, ProgressStore store) async {
    final controller = TextEditingController(text: store.displayName);
    final name = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('What should we call you?'),
        content: TextField(
          controller: controller,
          autofocus: true,
          maxLength: 32,
          textCapitalization: TextCapitalization.words,
          decoration: const InputDecoration(labelText: 'Name'),
          onSubmitted: (value) => Navigator.of(dialogContext).pop(value),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(controller.text),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    controller.dispose();
    if (name == null || !context.mounted) return;
    try {
      await store.updateDisplayName(name);
    } catch (error) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not update your profile: $error')),
        );
      }
    }
  }

  void _showSaved(
    BuildContext context,
    ProgressStore store,
    List<WorkplaceScenario> scenarios,
  ) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        child: SizedBox(
          height: MediaQuery.sizeOf(sheetContext).height * 0.72,
          child: scenarios.isEmpty
              ? const Center(
                  child: Padding(
                    padding: EdgeInsets.all(28),
                    child: Text(
                      'No saved situations yet. Bookmark a scenario to keep it here.',
                      textAlign: TextAlign.center,
                    ),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(18),
                  children: [
                    Text(
                      'Saved situations',
                      style: Theme.of(sheetContext).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 14),
                    ...scenarios.map(
                      (scenario) => ListTile(
                        title: Text(scenario.title),
                        subtitle: Text(scenario.summary),
                        leading: const Icon(Icons.bookmark_rounded),
                        onTap: () {
                          Navigator.of(sheetContext).pop();
                          Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => ScenarioScreen(
                                scenario: scenario,
                                store: store,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
        ),
      ),
    );
  }
}

class _ProfileAction extends StatelessWidget {
  const _ProfileAction({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: brandGreen),
        title: Text(title, style: const TextStyle(color: inkColor)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
      ),
    );
  }
}
