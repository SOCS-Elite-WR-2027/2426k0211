import 'package:flutter/material.dart';

import '../models/app_notification.dart';
import '../models/donation.dart';
import '../models/user_profile.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/foodshare_logo.dart';

class NotificationsPage extends StatelessWidget {
  final ValueChanged<Donation> onOpenDonation;

  const NotificationsPage({super.key, required this.onOpenDonation});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final notifications = state.notifications;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 12, 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Updates about your community',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
              ),
              if (notifications.any((item) => !item.isRead))
                TextButton(
                  onPressed: state.markAllNotificationsRead,
                  child: const Text('Mark all read'),
                ),
              if (notifications.isNotEmpty)
                IconButton(
                  tooltip: 'Clear notifications',
                  onPressed: () => _confirmClear(context, state),
                  icon: const Icon(Icons.delete_outline_rounded),
                ),
            ],
          ),
        ),
        Expanded(
          child: notifications.isEmpty
              ? const EmptyStateView(
                  icon: Icons.notifications_none_rounded,
                  title: 'You’re all caught up',
                  subtitle: 'Donation and pickup updates will appear here.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  itemCount: notifications.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return _NotificationCard(
                      notification: notification,
                      onTap: () {
                        state.markNotificationAsRead(notification.id);
                        final donationId = notification.donationId;
                        if (donationId == null) return;
                        final donation = state.findDonationById(donationId);
                        if (donation != null) onOpenDonation(donation);
                      },
                    );
                  },
                ),
        ),
      ],
    );
  }

  Future<void> _confirmClear(BuildContext context, AppState state) async {
    final clear = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Clear notifications?'),
        content: const Text('This removes all notification history from this session.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear'),
          ),
        ],
      ),
    );
    if (clear == true) state.clearNotifications();
  }
}

class _NotificationCard extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;

  const _NotificationCard({
    required this.notification,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final icon = switch (notification.type) {
      NotificationType.request => Icons.handshake_outlined,
      NotificationType.statusUpdate => Icons.track_changes_rounded,
      NotificationType.safetyAlert => Icons.health_and_safety_outlined,
    };
    return Card(
      color: notification.isRead ? null : AppColors.softGreenSurface,
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(icon, color: AppColors.primaryGreen),
        ),
        title: Text(
          notification.title,
          style: TextStyle(
            fontWeight: notification.isRead ? FontWeight.w600 : FontWeight.w800,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Text(
            '${notification.message}\n${_timeAgo(notification.createdAt)}',
          ),
        ),
        isThreeLine: true,
        trailing: notification.isRead
            ? const Icon(Icons.chevron_right_rounded)
            : const CircleAvatar(
                radius: 5,
                backgroundColor: AppColors.primaryGreen,
              ),
        onTap: onTap,
      ),
    );
  }

  String _timeAgo(DateTime date) {
    final difference = DateTime.now().difference(date);
    if (difference.inMinutes < 1) return 'Just now';
    if (difference.inHours < 1) return '${difference.inMinutes}m ago';
    if (difference.inDays < 1) return '${difference.inHours}h ago';
    return '${difference.inDays}d ago';
  }
}

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameController;
  late final TextEditingController _organizationController;
  late final TextEditingController _emailController;
  late final TextEditingController _phoneController;
  late final TextEditingController _locationController;
  late final TextEditingController _bioController;
  bool _initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    final user = AppStateScope.of(context).currentUser!;
    _nameController = TextEditingController(text: user.name);
    _organizationController = TextEditingController(text: user.organization);
    _emailController = TextEditingController(text: user.email);
    _phoneController = TextEditingController(text: user.phone);
    _locationController = TextEditingController(text: user.location);
    _bioController = TextEditingController(text: user.bio);
    _initialized = true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _organizationController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _locationController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final state = AppStateScope.of(context);
    final current = state.currentUser!;
    state.updateProfile(
      UserProfile(
        id: current.id,
        name: _nameController.text.trim(),
        organization: _organizationController.text.trim(),
        email: _emailController.text.trim(),
        phone: _phoneController.text.trim(),
        location: _locationController.text.trim(),
        role: current.role,
        bio: _bioController.text.trim(),
      ),
    );
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Edit profile')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Full name'),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _organizationController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Organization'),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email'),
              validator: (value) => value != null && value.contains('@')
                  ? null
                  : 'Enter a valid email address.',
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'Phone'),
              validator: (value) => (value?.trim().length ?? 0) >= 7
                  ? null
                  : 'Enter a valid phone number.',
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(labelText: 'Location'),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _bioController,
              minLines: 3,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'About you',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              height: 52,
              child: ElevatedButton(
                onPressed: _save,
                child: const Text('Save profile'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SettingsSectionTitle(title: 'Appearance'),
          Card(
            child: Column(
              children: AppThemeOption.values.map((option) {
                return RadioListTile<AppThemeOption>(
                  value: option,
                  groupValue: state.themeOption,
                  title: Text(option.label),
                  secondary: const Icon(Icons.palette_outlined),
                  onChanged: (value) {
                    if (value != null) state.setThemeOption(value);
                  },
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 20),
          const _SettingsSectionTitle(title: 'Language'),
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: DropdownButtonFormField<String>(
                value: state.languageCode,
                decoration: const InputDecoration(
                  labelText: 'App language',
                  border: InputBorder.none,
                ),
                items: const [
                  DropdownMenuItem(value: 'en', child: Text('English')),
                  DropdownMenuItem(value: 'hi', child: Text('हिन्दी')),
                  DropdownMenuItem(value: 'es', child: Text('Español')),
                ],
                onChanged: (value) {
                  if (value != null) state.setLanguageCode(value);
                },
              ),
            ),
          ),
          const SizedBox(height: 20),
          const _SettingsSectionTitle(title: 'Notifications & safety'),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  secondary: const Icon(Icons.notifications_active_outlined),
                  title: const Text('Donation alerts'),
                  subtitle: const Text('Requests and status updates'),
                  value: state.alertsEnabled,
                  onChanged: state.setAlertsEnabled,
                ),
                const Divider(height: 1, indent: 56),
                SwitchListTile(
                  secondary: const Icon(Icons.health_and_safety_outlined),
                  title: const Text('Food safety reminders'),
                  subtitle: const Text('Handling and pickup guidance'),
                  value: state.safetyRemindersEnabled,
                  onChanged: state.setSafetyRemindersEnabled,
                ),
                const Divider(height: 1, indent: 56),
                SwitchListTile(
                  secondary: const Icon(Icons.hide_source_outlined),
                  title: const Text('Hide expired donations'),
                  value: state.autoHideExpired,
                  onChanged: state.setAutoHideExpired,
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _SettingsSectionTitle(title: 'Local data'),
          Card(
            child: ListTile(
              leading: const Icon(Icons.refresh_rounded),
              title: const Text('Restore sample data'),
              subtitle: const Text('Reset donation examples and notifications'),
              onTap: () => _restoreSampleData(context, state),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _restoreSampleData(BuildContext context, AppState state) async {
    final restore = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Restore sample data?'),
        content: const Text('This replaces the current local donations and alerts.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Restore'),
          ),
        ],
      ),
    );
    if (restore == true) {
      state.resetSampleData();
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Sample data restored.')),
        );
      }
    }
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String title;

  const _SettingsSectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleMedium
            ?.copyWith(fontWeight: FontWeight.w800),
      ),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About FoodShare')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: Column(
              children: [
                FoodShareLogo(size: 88),
                SizedBox(height: 12),
                Text(
                  'FoodShare',
                  style: TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 28,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  'Share Food, Save Lives',
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const _AboutCard(
            icon: Icons.favorite_outline_rounded,
            title: 'Our mission',
            body:
                'FoodShare connects food donors with local NGOs and community groups so fresh surplus food can reach people who need it.',
          ),
          const SizedBox(height: 12),
          const _AboutCard(
            icon: Icons.route_outlined,
            title: 'How it works',
            body:
                'Donors list safe food and a pickup deadline. Community partners browse listings, request a pickup and follow each donation through collection and delivery.',
          ),
          const SizedBox(height: 12),
          const FoodSafetyBanner(),
          const SizedBox(height: 16),
          const Text(
            'This demo uses local sample data on this device. It does not send listings or requests to a server.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.textMuted, fontSize: 13),
          ),
          const SizedBox(height: 16),
          const Center(
            child: Text(
              'FoodShare · Version 1.0.0',
              style: TextStyle(color: AppColors.textMuted),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String body;

  const _AboutCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppColors.primaryGreen),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 6),
                  Text(body, style: const TextStyle(height: 1.45)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ErrorRecoveryPage extends StatelessWidget {
  const ErrorRecoveryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Help & recovery')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              color: AppColors.softGreenSurface,
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Column(
              children: [
                Icon(Icons.support_agent_rounded,
                    size: 54, color: AppColors.primaryGreen),
                SizedBox(height: 12),
                Text(
                  'Let’s get things working again',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 19, fontWeight: FontWeight.w800),
                ),
                SizedBox(height: 6),
                Text(
                  'Your demo data stays on this device.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppColors.textMuted),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const _HelpTile(
            title: 'I cannot find a donation',
            body:
                'Clear the search text or choose “All food” in Browse. Expired listings may be hidden in Settings.',
          ),
          const _HelpTile(
            title: 'A request did not appear',
            body:
                'Requests are available to NGO / Recipient demo accounts. Open a listing marked Available and send the pickup details.',
          ),
          const _HelpTile(
            title: 'My sample list looks wrong',
            body:
                'Restore the starter donations and notifications from Settings → Restore sample data.',
          ),
          const SizedBox(height: 18),
          OutlinedButton.icon(
            onPressed: () => state.resetSampleData(),
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Restore sample donations'),
          ),
        ],
      ),
    );
  }
}

class _HelpTile extends StatelessWidget {
  final String title;
  final String body;

  const _HelpTile({required this.title, required this.body});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ExpansionTile(
        leading: const Icon(Icons.help_outline_rounded, color: AppColors.primaryGreen),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        children: [Text(body, style: const TextStyle(height: 1.4))],
      ),
    );
  }
}

String? _requiredValidator(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required.' : null;
