import 'package:flutter/material.dart';

import '../models/donation.dart';
import '../models/user_profile.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AddDonationPage extends StatefulWidget {
  const AddDonationPage({super.key});

  @override
  State<AddDonationPage> createState() => _AddDonationPageState();
}

class _AddDonationPageState extends State<AddDonationPage> {
  final _formKey = GlobalKey<FormState>();
  final _foodController = TextEditingController();
  final _quantityController = TextEditingController();
  final _servingsController = TextEditingController();
  final _locationController = TextEditingController();
  final _safetyController = TextEditingController();
  DonationCategory _category = DonationCategory.cookedMeals;
  DietaryType _dietaryType = DietaryType.vegetarian;
  StorageCondition _storageCondition = StorageCondition.refrigerated;
  DateTime _deadline = DateTime.now().add(const Duration(hours: 4));
  bool _hygieneConfirmed = false;

  @override
  void dispose() {
    _foodController.dispose();
    _quantityController.dispose();
    _servingsController.dispose();
    _locationController.dispose();
    _safetyController.dispose();
    super.dispose();
  }

  Future<void> _selectDeadline() async {
    final now = DateTime.now();
    final date = await showDatePicker(
      context: context,
      initialDate: _deadline,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(_deadline),
    );
    if (time == null || !mounted) return;
    final selected = DateTime(
      date.year,
      date.month,
      date.day,
      time.hour,
      time.minute,
    );
    if (!selected.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Choose a collection deadline in the future.')),
      );
      return;
    }
    setState(() => _deadline = selected);
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;
    if (!_hygieneConfirmed) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please confirm the food safety checklist.'),
        ),
      );
      return;
    }
    AppStateScope.of(context).addDonation(
      foodName: _foodController.text,
      category: _category,
      dietaryType: _dietaryType,
      quantity: _quantityController.text,
      estimatedServings: int.parse(_servingsController.text.trim()),
      location: _locationController.text,
      collectionDeadline: _deadline,
      storageCondition: _storageCondition,
      safetyNotes: _safetyController.text,
      hygieneConfirmed: _hygieneConfirmed,
    );
    Navigator.of(context).pop();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Your food donation is now listed.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add food donation')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Tell your community what you can share.',
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.textMuted,
                  ),
            ),
            const SizedBox(height: 20),
            TextFormField(
              controller: _foodController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Food name',
                hintText: 'e.g. Fresh vegetable meal boxes',
                prefixIcon: Icon(Icons.restaurant_menu_rounded),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<DonationCategory>(
              value: _category,
              decoration: const InputDecoration(labelText: 'Food category'),
              items: DonationCategory.values
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item.label),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _category = value);
              },
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<DietaryType>(
              value: _dietaryType,
              decoration: const InputDecoration(labelText: 'Dietary type'),
              items: DietaryType.values
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item.label),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _dietaryType = value);
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _quantityController,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Quantity',
                hintText: 'e.g. 12 meal boxes',
                prefixIcon: Icon(Icons.scale_outlined),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _servingsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Estimated servings',
                prefixIcon: Icon(Icons.people_outline_rounded),
              ),
              validator: (value) {
                final servings = int.tryParse(value?.trim() ?? '');
                if (servings == null || servings < 1) {
                  return 'Enter a number greater than zero.';
                }
                return null;
              },
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _locationController,
              textCapitalization: TextCapitalization.words,
              decoration: const InputDecoration(
                labelText: 'Pickup location',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              validator: _requiredValidator,
            ),
            const SizedBox(height: 14),
            DropdownButtonFormField<StorageCondition>(
              value: _storageCondition,
              decoration: const InputDecoration(labelText: 'Storage condition'),
              items: StorageCondition.values
                  .map((item) => DropdownMenuItem(
                        value: item,
                        child: Text(item.label),
                      ))
                  .toList(),
              onChanged: (value) {
                if (value != null) setState(() => _storageCondition = value);
              },
            ),
            const SizedBox(height: 14),
            Card(
              child: ListTile(
                leading: const Icon(Icons.event_available_rounded,
                    color: AppColors.primaryGreen),
                title: const Text('Collection deadline'),
                subtitle: Text(
                  MaterialLocalizations.of(context).formatFullDate(_deadline) +
                      ' · ' +
                      MaterialLocalizations.of(context)
                          .formatTimeOfDay(TimeOfDay.fromDateTime(_deadline)),
                ),
                trailing: const Icon(Icons.edit_calendar_outlined),
                onTap: _selectDeadline,
              ),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: _safetyController,
              minLines: 2,
              maxLines: 4,
              textCapitalization: TextCapitalization.sentences,
              decoration: const InputDecoration(
                labelText: 'Allergens or handling notes',
                hintText: 'Share anything recipients should know.',
                alignLabelWithHint: true,
              ),
            ),
            const SizedBox(height: 12),
            CheckboxListTile(
              value: _hygieneConfirmed,
              onChanged: (value) =>
                  setState(() => _hygieneConfirmed = value ?? false),
              contentPadding: EdgeInsets.zero,
              controlAffinity: ListTileControlAffinity.leading,
              title: const Text(
                'I confirm this food is fresh, safely handled, and packed in clean containers.',
                style: TextStyle(fontSize: 14),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: _submit,
                icon: const Icon(Icons.volunteer_activism_rounded),
                label: const Text('Publish donation'),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}

String? _requiredValidator(String? value) =>
    value == null || value.trim().isEmpty ? 'This field is required.' : null;

class DonationDetailPage extends StatelessWidget {
  final String donationId;

  const DonationDetailPage({super.key, required this.donationId});

  @override
  Widget build(BuildContext context) {
    final state = AppStateScope.of(context);
    final donation = state.findDonationById(donationId);
    if (donation == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Donation details')),
        body: const EmptyStateView(
          icon: Icons.error_outline_rounded,
          title: 'Donation not found',
          subtitle: 'This listing may have been removed.',
        ),
      );
    }
    final user = state.currentUser!;
    final nextStatusIndex = donation.status.index + 1;
    final hasNextStatus = nextStatusIndex < DonationStatus.values.length;
    final nextStatus =
        hasNextStatus ? DonationStatus.values[nextStatusIndex] : null;
    final canRequest =
        user.role == UserRole.ngo &&
        donation.status == DonationStatus.available &&
        !donation.isExpired;

    return Scaffold(
      appBar: AppBar(title: const Text('Donation details')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          Container(
            height: 170,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(
                colors: [AppColors.softGreenSurface, Color(0xFFC8E6C9)],
              ),
            ),
            child: Icon(
              donation.category.icon,
              size: 76,
              color: AppColors.primaryGreen,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  donation.foodName,
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.w800),
                ),
              ),
              StatusBadge(status: donation.status),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${donation.category.label} · ${donation.dietaryType.label}',
            style: const TextStyle(color: AppColors.textMuted),
          ),
          const SizedBox(height: 20),
          _DetailSection(
            title: 'Donation information',
            children: [
              _DetailRow(icon: Icons.scale_outlined, label: 'Quantity', value: donation.quantity),
              _DetailRow(icon: Icons.people_outline_rounded, label: 'Estimated servings', value: '${donation.estimatedServings} people'),
              _DetailRow(icon: Icons.storefront_outlined, label: 'Donated by', value: donation.donorName),
              _DetailRow(icon: Icons.location_on_outlined, label: 'Pickup location', value: donation.location),
              _DetailRow(icon: Icons.schedule_rounded, label: 'Collection deadline', value: '${donation.remainingTimeLabel} · ${MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(donation.collectionDeadline))}'),
              _DetailRow(icon: Icons.ac_unit_outlined, label: 'Storage', value: donation.storageCondition.label),
              _DetailRow(icon: Icons.health_and_safety_outlined, label: 'Food safety', value: donation.safetyNotes),
            ],
          ),
          if (donation.requestedBy != null) ...[
            const SizedBox(height: 14),
            _DetailSection(
              title: 'Request and pickup',
              children: [
                _DetailRow(icon: Icons.handshake_outlined, label: 'Requested by', value: donation.requestedBy!),
                _DetailRow(icon: Icons.phone_outlined, label: 'Contact', value: donation.requesterPhone ?? 'Not provided'),
                _DetailRow(icon: Icons.local_shipping_outlined, label: 'Pickup plan', value: donation.pickupEta ?? 'To be confirmed'),
              ],
            ),
          ],
          const SizedBox(height: 16),
          Text(
            'Donation status',
            style: Theme.of(context)
                .textTheme
                .titleLarge
                ?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          _StatusTimeline(status: donation.status),
          const SizedBox(height: 20),
          if (canRequest)
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => showRequestDialog(context, donation),
                icon: const Icon(Icons.volunteer_activism_outlined),
                label: const Text('Request this food'),
              ),
            )
          else if (nextStatus != null &&
              donation.status != DonationStatus.available)
            SizedBox(
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () {
                  state.updateDonationStatus(donation.id, nextStatus);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Status updated: ${nextStatus.label}.')),
                  );
                },
                icon: const Icon(Icons.update_rounded),
                label: Text('Mark as ${nextStatus.label.toLowerCase()}'),
              ),
            ),
        ],
      ),
    );
  }
}

Future<void> showRequestDialog(BuildContext context, Donation donation) async {
  final state = AppStateScope.of(context);
  final user = state.currentUser;
  if (user == null || user.role != UserRole.ngo) return;
  final formKey = GlobalKey<FormState>();
  final etaController = TextEditingController(text: 'Within 1 hour');
  final nameController = TextEditingController(text: user.organization);
  final phoneController = TextEditingController(text: user.phone);
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => AlertDialog(
      title: const Text('Request this donation'),
      content: Form(
        key: formKey,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Confirm your pickup details for ${donation.foodName}.',
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(labelText: 'Organization'),
                validator: _requiredValidator,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(labelText: 'Contact phone'),
                validator: (value) =>
                    (value?.trim().length ?? 0) < 7 ? 'Enter a valid phone.' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: etaController,
                decoration: const InputDecoration(labelText: 'Pickup ETA'),
                validator: _requiredValidator,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(dialogContext, false),
          child: const Text('Cancel'),
        ),
        FilledButton(
          onPressed: () {
            if (formKey.currentState!.validate()) {
              Navigator.pop(dialogContext, true);
            }
          },
          child: const Text('Send request'),
        ),
      ],
    ),
  );
  if (confirmed == true) {
    state.requestDonation(
      donationId: donation.id,
      requesterName: nameController.text,
      requesterPhone: phoneController.text,
      pickupEta: etaController.text,
    );
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Your request has been sent to the donor.')),
      );
    }
  }
  etaController.dispose();
  nameController.dispose();
  phoneController.dispose();
}

class _DetailSection extends StatelessWidget {
  final String title;
  final List<Widget> children;

  const _DetailSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: AppColors.primaryGreen),
          const SizedBox(width: 10),
          SizedBox(
            width: 118,
            child: Text(label, style: const TextStyle(color: AppColors.textMuted)),
          ),
          Expanded(
            child: Text(value, style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}

class _StatusTimeline extends StatelessWidget {
  final DonationStatus status;

  const _StatusTimeline({required this.status});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: DonationStatus.values.map((step) {
        final isDone = step.index <= status.index;
        final isCurrent = step == status;
        return Row(
          children: [
            Column(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: BoxDecoration(
                    color: isDone ? AppColors.primaryGreen : Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isDone ? AppColors.primaryGreen : AppColors.borderLight,
                      width: 2,
                    ),
                  ),
                  child: isDone
                      ? const Icon(Icons.check_rounded, size: 16, color: Colors.white)
                      : null,
                ),
                if (step != DonationStatus.completed)
                  Container(
                    width: 2,
                    height: 25,
                    color: isDone ? AppColors.primaryGreen : AppColors.borderLight,
                  ),
              ],
            ),
            const SizedBox(width: 12),
            Text(
              step.label,
              style: TextStyle(
                fontWeight: isCurrent ? FontWeight.w800 : FontWeight.w500,
                color: isCurrent ? AppColors.primaryDark : AppColors.textMuted,
              ),
            ),
            if (isCurrent) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.softGreenSurface,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  status.label,
                  style: const TextStyle(
                    color: AppColors.primaryDark,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ],
        );
      }).toList(),
    );
  }
}
