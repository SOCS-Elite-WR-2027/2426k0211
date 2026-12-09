import 'package:material_ui/material_ui.dart';

import '../../app.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key, required this.onContinue});

  final Future<void> Function() onContinue;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 58,
                    height: 58,
                    decoration: BoxDecoration(
                      color: brandGreen,
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: const Icon(
                      Icons.spa_outlined,
                      color: Colors.white,
                      size: 31,
                    ),
                  ),
                  const SizedBox(height: 52),
                  const PillLabel('YOUR FIRST WEEK, MADE EASIER'),
                  const SizedBox(height: 20),
                  Text(
                    'Build confidence,\\none moment at a time.',
                    style: Theme.of(context).textTheme.headlineMedium
                        ?.copyWith(fontSize: 38),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'Real workplace situations, thoughtful advice, and quick '
                    'practice to help you feel at home at work.',
                    style: TextStyle(
                      color: mutedColor,
                      height: 1.6,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const _WelcomeFeature(
                    icon: Icons.chat_bubble_outline,
                    text: 'Learn from everyday work situations',
                  ),
                  const SizedBox(height: 14),
                  const _WelcomeFeature(
                    icon: Icons.check_circle_outline,
                    text: 'Practice with quick, low-pressure quizzes',
                  ),
                  const SizedBox(height: 14),
                  const _WelcomeFeature(
                    icon: Icons.insights_outlined,
                    text: 'Track your progress privately on this device',
                  ),
                  const SizedBox(height: 38),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () async {
                        try {
                          await onContinue();
                        } catch (error) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'Could not save your local profile: $error',
                                ),
                              ),
                            );
                          }
                        }
                      },
                      child: const Text('Continue as a learner'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Center(
                    child: Text(
                      'No account needed. Your learning stays on this device.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: mutedColor, fontSize: 12),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _WelcomeFeature extends StatelessWidget {
  const _WelcomeFeature({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: brandGreen, size: 22),
        const SizedBox(width: 12),
        Expanded(
          child: Text(text, style: const TextStyle(color: inkColor)),
        ),
      ],
    );
  }
}
