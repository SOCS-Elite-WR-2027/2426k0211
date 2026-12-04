import 'package:flutter/material.dart';

import '../models/donation.dart';
import '../models/user_profile.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';
import '../widgets/foodshare_logo.dart';
import 'account_pages.dart';
import 'donation_pages.dart';

class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _selectedIndex = 0;

  void _openDonation(Donation donation) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DonationDetailPage(donationId: donation.id),
      ),
    );
  }

  void _openAddDonation() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const AddDonationPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = AppStateScope.of(context);
    final pages = [
      HomeTab(
        onBrowse: () => setState(() => _selectedIndex = 1),
        onAddDonation: _openAddDonation,
        onOpenDonation: _openDonation,
      ),
      BrowseTab(onOpenDonation: _openDonation),
      NotificationsPage(onOpenDonation: _openDonation),
      ProfileTab(
        onOpenSettings: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const SettingsPage()),
        ),
        onOpenAbout: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const AboutPage()),
        ),
        onOpenErrorHelp: () => Navigator.of(context).push(
          MaterialPageRoute<void>(builder: (_) => const ErrorRecoveryPage()),
        ),
      ),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const FoodShareLogo(size: 36, showText: true),
        actions: [
          IconButton(
            tooltip: 'About FoodShare',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AboutPage()),
            ),
            icon: const Icon(Icons.info_outline_rounded),
          ),
          const SizedBox(width: 4),
        ],
      ),
      body: IndexedStack(index: _selectedIndex, children: pages),
      floatingActionButton: _selectedIndex < 2
          ? FloatingActionButton.extended(
              onPressed: _openAddDonation,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Donate food'),
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: [
          const NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home_rounded),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: Icon(Icons.search_rounded),
            label: 'Browse',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: appState.unreadNotificationCount > 0,
              label: Text('${appState.unreadNotificationCount}'),
              child: const Icon(Icons.notifications_outlined),
            ),
            selectedIcon: const Icon(Icons.notifications_rounded),
            label: 'Alerts',
          ),
          const NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            selectedIcon: Icon(Icons.person_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeTab extends StatelessWidget {
  final VoidCallback onBrowse;
  final VoidCallback onAddDonation;
  final ValueChanged<Donation> onOpenDonation;

  const HomeTab({
    super.key,
    required this.onBrowse,
    required this.onAddDonation,
    required this.onOpenDonation,
  });

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.currentUser!;
    final donations = state.donations
        .where((d) =>
            d.status == DonationStatus.available &&
            !d.isExpired &&
            (!state.autoHideExpired || !d.isExpired))
        .take(3)
        .toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
      children: [
        Text(
          'Hello, ${user.name.split(' ').first} 👋',
          style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
        ),
        const SizedBox(height: 5),
        const Text(
          'A little sharing can make a big difference.',
          style: TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 20),
        _ImpactCard(
          servings: state.totalServingsShared,
          available: state.availableCount,
          completed: state.completedCount,
        ),
        const SizedBox(height: 16),
        FoodSafetyBanner(
          onTapGuidelines: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const AboutPage()),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: Text(
                'Available nearby',
                style: Theme.of(context)
                    .textTheme
                    .titleLarge
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ),
            TextButton(onPressed: onBrowse, child: const Text('See all')),
          ],
        ),
        if (donations.isEmpty)
          const EmptyStateView(
            icon: Icons.volunteer_activism_outlined,
            title: 'No food listed right now',
            subtitle: 'Check back soon or share a donation with your community.',
          )
        else
          ...donations.map(
            (donation) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: DonationCard(
                donation: donation,
                onTap: () => onOpenDonation(donation),
                onQuickRequest: user.role == UserRole.ngo
                    ? () => showRequestDialog(context, donation)
                    : null,
              ),
            ),
          ),
        const SizedBox(height: 14),
        OutlinedButton.icon(
          onPressed: onAddDonation,
          icon: const Icon(Icons.add_circle_outline_rounded),
          label: const Text('Share a food donation'),
        ),
      ],
    );
  }
}

class _ImpactCard extends StatelessWidget {
  final int servings;
  final int available;
  final int completed;

  const _ImpactCard({
    required this.servings,
    required this.available,
    required this.completed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [AppColors.primaryGreen, AppColors.primaryDark],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Together, we make an impact',
            style: TextStyle(color: Colors.white70, fontSize: 14),
          ),
          const SizedBox(height: 5),
          Text(
            '$servings',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 38,
              fontWeight: FontWeight.w800,
            ),
          ),
          const Text(
            'estimated servings shared',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _ImpactMetric(label: '$available available', icon: Icons.restaurant),
              const SizedBox(width: 20),
              _ImpactMetric(label: '$completed completed', icon: Icons.check_circle_outline),
            ],
          ),
        ],
      ),
    );
  }
}

class _ImpactMetric extends StatelessWidget {
  final String label;
  final IconData icon;

  const _ImpactMetric({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          Icon(icon, size: 17, color: Colors.white70),
          const SizedBox(width: 6),
          Flexible(
            child: Text(
              label,
              style: const TextStyle(color: Colors.white, fontSize: 12),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}

class BrowseTab extends StatelessWidget {
  final ValueChanged<Donation> onOpenDonation;

  const BrowseTab({super.key, required this.onOpenDonation});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final donations = state.filteredDonations;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 8),
          child: TextField(
            onChanged: state.setSearchQuery,
            decoration: InputDecoration(
              hintText: state.t('searchHint'),
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: state.searchQuery.isEmpty
                  ? null
                  : IconButton(
                      tooltip: 'Clear search',
                      onPressed: () => state.setSearchQuery(''),
                      icon: const Icon(Icons.close_rounded),
                    ),
            ),
          ),
        ),
        SizedBox(
          height: 48,
          child: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            scrollDirection: Axis.horizontal,
            children: [
              _CategoryFilter(
                label: 'All food',
                selected: state.selectedCategory == null,
                onTap: () => state.setSelectedCategory(null),
              ),
              ...DonationCategory.values.map(
                (category) => _CategoryFilter(
                  label: category.label,
                  selected: state.selectedCategory == category,
                  onTap: () => state.setSelectedCategory(category),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: donations.isEmpty
              ? const EmptyStateView(
                  icon: Icons.search_off_rounded,
                  title: 'No matching donations',
                  subtitle: 'Try another food name, location or category.',
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
                  itemCount: donations.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final donation = donations[index];
                    return DonationCard(
                      donation: donation,
                      onTap: () => onOpenDonation(donation),
                      onQuickRequest: state.currentUser?.role == UserRole.ngo
                          ? () => showRequestDialog(context, donation)
                          : null,
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class _CategoryFilter extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _CategoryFilter({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}

class ProfileTab extends StatelessWidget {
  final VoidCallback onOpenSettings;
  final VoidCallback onOpenAbout;
  final VoidCallback onOpenErrorHelp;

  const ProfileTab({
    super.key,
    required this.onOpenSettings,
    required this.onOpenAbout,
    required this.onOpenErrorHelp,
  });

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final user = state.currentUser!;
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const SizedBox(height: 12),
        CircleAvatar(
          radius: 42,
          backgroundColor: AppColors.softGreenSurface,
          child: Text(
            user.initials,
            style: const TextStyle(
              fontSize: 27,
              color: AppColors.primaryDark,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          user.name,
          textAlign: TextAlign.center,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontWeight: FontWeight.w800),
        ),
        Text(
          user.organization,
          textAlign: TextAlign.center,
          style: const TextStyle(color: AppColors.textMuted),
        ),
        const SizedBox(height: 20),
        _ProfileMenuTile(
          icon: Icons.person_outline_rounded,
          title: 'Edit profile',
          subtitle: 'Contact details and organization',
          onTap: () => Navigator.of(context).push(
            MaterialPageRoute<void>(builder: (_) => const EditProfilePage()),
          ),
        ),
        _ProfileMenuTile(
          icon: Icons.settings_outlined,
          title: 'Settings',
          subtitle: 'Appearance, alerts and preferences',
          onTap: onOpenSettings,
        ),
        _ProfileMenuTile(
          icon: Icons.info_outline_rounded,
          title: 'About FoodShare',
          subtitle: 'How food sharing works',
          onTap: onOpenAbout,
        ),
        _ProfileMenuTile(
          icon: Icons.help_outline_rounded,
          title: 'Help & recovery',
          subtitle: 'Troubleshoot common issues',
          onTap: onOpenErrorHelp,
        ),
        const SizedBox(height: 12),
        OutlinedButton.icon(
          onPressed: () async {
            final shouldLogout = await showDialog<bool>(
              context: context,
              builder: (context) => AlertDialog(
                title: const Text('Sign out?'),
                content: const Text('You can sign back in any time.'),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context, false),
                    child: const Text('Cancel'),
                  ),
                  FilledButton(
                    onPressed: () => Navigator.pop(context, true),
                    child: const Text('Sign out'),
                  ),
                ],
              ),
            );
            if (shouldLogout == true && context.mounted) state.logout();
          },
          icon: const Icon(Icons.logout_rounded),
          label: const Text('Sign out'),
        ),
      ],
    );
  }
}

class _ProfileMenuTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ProfileMenuTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: AppColors.primaryGreen),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: onTap,
      ),
    );
  }
}
