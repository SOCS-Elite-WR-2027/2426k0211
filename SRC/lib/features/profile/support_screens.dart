import 'package:material_ui/material_ui.dart';

import '../../app.dart';
import '../../data/progress_store.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Learning preferences',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Card(
              child: SwitchListTile(
                value: store.notificationsEnabled,
                onChanged: (value) =>
                    _updateNotificationPreference(context, store, value),
                title: const Text('Learning reminders'),
                subtitle: const Text(
                  'Save your preference for future reminders. '
                  'Device push notifications are not configured.',
                ),
                activeTrackColor: brandGreen,
              ),
            ),
            const SizedBox(height: 18),
            Text('Privacy', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 10),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(18),
                child: Text(
                  'Your display name, saved situations, quiz progress, and '
                  'self-assessments are stored locally on this device. '
                  'This version does not create an account or sync data.',
                  style: TextStyle(height: 1.5),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key, required this.store});

  final ProgressStore store;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: AnimatedBuilder(
        animation: store,
        builder: (context, _) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F0EA),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.notifications_none_rounded, color: brandGreen),
                  SizedBox(height: 12),
                  Text(
                    'A calmer way to learn',
                    style: TextStyle(
                      color: inkColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  SizedBox(height: 7),
                  Text(
                    'There are no new notifications. Learning reminders are '
                    'not sent by this local-only version.',
                    style: TextStyle(color: mutedColor, height: 1.5),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Card(
              child: SwitchListTile(
                value: store.notificationsEnabled,
                onChanged: (value) =>
                    _updateNotificationPreference(context, store, value),
                title: const Text('Allow learning reminders'),
                subtitle: const Text(
                  'Remember this preference for when reminders are available.',
                ),
                activeTrackColor: brandGreen,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Future<void> _updateNotificationPreference(
  BuildContext context,
  ProgressStore store,
  bool value,
) async {
  try {
    await store.setNotificationsEnabled(value);
  } catch (error) {
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not save notification preference: $error'),
        ),
      );
    }
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Fresherforge')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            height: 116,
            decoration: BoxDecoration(
              color: brandGreen,
              borderRadius: BorderRadius.circular(24),
            ),
            child: const Center(
              child: Icon(Icons.spa_outlined, color: Colors.white, size: 44),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Workplace confidence grows one moment at a time.',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 12),
          const Text(
            'Fresherforge helps new employees practice thoughtful workplace '
            'habits with real-life situations, practical guidance, quick '
            'quizzes, and private self-reflection.',
            style: TextStyle(color: mutedColor, height: 1.6),
          ),
          const SizedBox(height: 20),
          const Card(
            child: ListTile(
              title: Text('Version'),
              subtitle: Text('1.0.0 · Local learning edition'),
              leading: Icon(Icons.info_outline_rounded, color: brandGreen),
            ),
          ),
        ],
      ),
    );
  }
}
