import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../models/app_notification.dart';
import '../models/donation.dart';
import '../models/user_profile.dart';
import '../theme/app_theme.dart';

class AppState extends ChangeNotifier {
  UserProfile? _currentUser;
  List<Donation> _donations = SampleData.initialDonations();
  List<AppNotification> _notifications = SampleData.initialNotifications();

  String _searchQuery = '';
  DonationCategory? _selectedCategory;
  bool _onlyAvailableOnHome = false;

  AppThemeOption _themeOption = AppThemeOption.classicGreen;
  String _languageCode = 'en';
  bool _alertsEnabled = true;
  bool _safetyRemindersEnabled = true;
  bool _autoHideExpired = true;

  UserProfile? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;

  List<Donation> get donations => List.unmodifiable(_donations);
  List<AppNotification> get notifications => List.unmodifiable(_notifications);

  int get unreadNotificationCount =>
      _notifications.where((n) => !n.isRead).length;

  String get searchQuery => _searchQuery;
  DonationCategory? get selectedCategory => _selectedCategory;
  bool get onlyAvailableOnHome => _onlyAvailableOnHome;

  AppThemeOption get themeOption => _themeOption;
  String get languageCode => _languageCode;
  bool get alertsEnabled => _alertsEnabled;
  bool get safetyRemindersEnabled => _safetyRemindersEnabled;
  bool get autoHideExpired => _autoHideExpired;

  List<Donation> get filteredDonations {
    final query = _searchQuery.trim().toLowerCase();
    return _donations.where((d) {
      if (_autoHideExpired && d.isExpired) return false;
      if (_onlyAvailableOnHome && d.status != DonationStatus.available) {
        return false;
      }
      if (_selectedCategory != null && d.category != _selectedCategory) {
        return false;
      }
      if (query.isNotEmpty) {
        final matchName = d.foodName.toLowerCase().contains(query);
        final matchLocation = d.location.toLowerCase().contains(query);
        final matchDonor = d.donorName.toLowerCase().contains(query);
        final matchCategory = d.category.label.toLowerCase().contains(query);
        return matchName || matchLocation || matchDonor || matchCategory;
      }
      return true;
    }).toList();
  }

  int get availableCount =>
      _donations.where((d) => d.status == DonationStatus.available && !d.isExpired).length;

  int get totalServingsShared => _donations.fold(
        0,
        (sum, d) => sum + d.estimatedServings,
      );

  int get completedCount =>
      _donations.where((d) => d.status == DonationStatus.completed).length;

  Donation? findDonationById(String id) {
    for (final d in _donations) {
      if (d.id == id) return d;
    }
    return null;
  }

  // Authentication
  String? login({
    required String email,
    required String password,
    required UserRole role,
  }) {
    final trimmedEmail = email.trim();
    if (trimmedEmail.isEmpty || !trimmedEmail.contains('@')) {
      return 'Please enter a valid email address.';
    }
    if (password.trim().length < 4) {
      return 'Password must be at least 4 characters.';
    }

    if (trimmedEmail.toLowerCase() == SampleData.demoDonor.email) {
      _currentUser = SampleData.demoDonor.copyWith(role: role);
    } else if (trimmedEmail.toLowerCase() == SampleData.demoNgo.email) {
      _currentUser = SampleData.demoNgo.copyWith(role: role);
    } else {
      final rawName = trimmedEmail.split('@').first;
      final formattedName = rawName.isEmpty
          ? 'FoodShare Member'
          : rawName[0].toUpperCase() + rawName.substring(1);
      _currentUser = UserProfile(
        id: 'user-${DateTime.now().millisecondsSinceEpoch}',
        name: formattedName,
        organization: role == UserRole.donor ? 'Local Food Donor' : 'Community Helper NGO',
        email: trimmedEmail,
        phone: '+91 98000 12345',
        location: 'Central City',
        role: role,
        bio: role == UserRole.donor
            ? 'Sharing surplus safe food to help people in need.'
            : 'Collecting and distributing surplus food safely.',
      );
    }
    notifyListeners();
    return null;
  }

  String? register({
    required String name,
    required String organization,
    required String email,
    required String phone,
    required String location,
    required String password,
    required UserRole role,
  }) {
    if (name.trim().isEmpty) return 'Please enter your full name.';
    if (email.trim().isEmpty || !email.contains('@')) {
      return 'Please enter a valid email address.';
    }
    if (phone.trim().length < 7) return 'Please enter a valid phone number.';
    if (password.trim().length < 4) {
      return 'Password must be at least 4 characters.';
    }

    _currentUser = UserProfile(
      id: 'user-${DateTime.now().millisecondsSinceEpoch}',
      name: name.trim(),
      organization: organization.trim().isEmpty
          ? name.trim()
          : organization.trim(),
      email: email.trim(),
      phone: phone.trim(),
      location: location.trim().isEmpty ? 'City Center' : location.trim(),
      role: role,
      bio: role == UserRole.donor
          ? 'Committed to zero food waste and safe food sharing.'
          : 'Dedicated to timely food rescue and distribution.',
    );
    notifyListeners();
    return null;
  }

  void demoLogin(UserRole role) {
    _currentUser = role == UserRole.donor
        ? SampleData.demoDonor
        : SampleData.demoNgo;
    notifyListeners();
  }

  void logout() {
    _currentUser = null;
    notifyListeners();
  }

  void updateProfile(UserProfile updated) {
    _currentUser = updated;
    notifyListeners();
  }

  // Search & Filters
  void setSearchQuery(String value) {
    _searchQuery = value;
    notifyListeners();
  }

  void setSelectedCategory(DonationCategory? category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setOnlyAvailableOnHome(bool value) {
    _onlyAvailableOnHome = value;
    notifyListeners();
  }

  // Donations
  void addDonation({
    required String foodName,
    required DonationCategory category,
    required DietaryType dietaryType,
    required String quantity,
    required int estimatedServings,
    required String location,
    required DateTime collectionDeadline,
    required StorageCondition storageCondition,
    required String safetyNotes,
    required bool hygieneConfirmed,
  }) {
    final user = _currentUser ?? SampleData.demoDonor;
    final newDonation = Donation(
      id: 'don-${DateTime.now().millisecondsSinceEpoch}',
      foodName: foodName.trim(),
      category: category,
      dietaryType: dietaryType,
      quantity: quantity.trim(),
      estimatedServings: estimatedServings,
      donorName: user.organization.isNotEmpty ? user.organization : user.name,
      donorType: user.role == UserRole.donor ? 'Food Donor' : 'Partner',
      donorPhone: user.phone,
      location: location.trim(),
      preparedAt: DateTime.now(),
      collectionDeadline: collectionDeadline,
      storageCondition: storageCondition,
      safetyNotes: safetyNotes.trim().isEmpty
          ? storageCondition.safetyTip
          : safetyNotes.trim(),
      hygieneConfirmed: hygieneConfirmed,
      status: DonationStatus.available,
    );

    _donations = [newDonation, ..._donations];
    _pushNotification(
      title: 'New Food Donation Posted',
      message:
          '${newDonation.foodName} (${newDonation.quantity}) is now available at ${newDonation.location}.',
      type: NotificationType.statusUpdate,
      donationId: newDonation.id,
    );
    notifyListeners();
  }

  void requestDonation({
    required String donationId,
    required String requesterName,
    required String requesterPhone,
    required String pickupEta,
  }) {
    final now = DateTime.now();
    _donations = _donations.map((d) {
      if (d.id != donationId) return d;
      return d.copyWith(
        status: DonationStatus.pending,
        requestedBy: requesterName.trim(),
        requesterPhone: requesterPhone.trim(),
        pickupEta: pickupEta.trim(),
        updatedAt: now,
      );
    }).toList();

    final donation = findDonationById(donationId);
    if (donation != null) {
      _pushNotification(
        title: 'Food Request Sent',
        message:
            '${requesterName.trim()} requested "${donation.foodName}". Status is now Pending.',
        type: NotificationType.request,
        donationId: donationId,
      );
    }
    notifyListeners();
  }

  void updateDonationStatus(String donationId, DonationStatus nextStatus) {
    final now = DateTime.now();
    _donations = _donations.map((d) {
      if (d.id != donationId) return d;
      return d.copyWith(
        status: nextStatus,
        updatedAt: now,
      );
    }).toList();

    final donation = findDonationById(donationId);
    if (donation != null) {
      _pushNotification(
        title: 'Donation ${nextStatus.label}',
        message: '"${donation.foodName}" status updated to ${nextStatus.label}.',
        type: NotificationType.statusUpdate,
        donationId: donationId,
      );
    }
    notifyListeners();
  }

  // Notifications
  void _pushNotification({
    required String title,
    required String message,
    required NotificationType type,
    String? donationId,
  }) {
    if (!_alertsEnabled) return;
    _notifications = [
      AppNotification(
        id: 'notif-${DateTime.now().microsecondsSinceEpoch}',
        title: title,
        message: message,
        type: type,
        createdAt: DateTime.now(),
        isRead: false,
        donationId: donationId,
      ),
      ..._notifications,
    ];
  }

  void markNotificationAsRead(String id) {
    _notifications = _notifications
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
    notifyListeners();
  }

  void markAllNotificationsRead() {
    _notifications =
        _notifications.map((n) => n.copyWith(isRead: true)).toList();
    notifyListeners();
  }

  void clearNotifications() {
    _notifications = [];
    notifyListeners();
  }

  // Settings
  void setThemeOption(AppThemeOption option) {
    _themeOption = option;
    notifyListeners();
  }

  void setLanguageCode(String code) {
    _languageCode = code;
    notifyListeners();
  }

  void setAlertsEnabled(bool value) {
    _alertsEnabled = value;
    notifyListeners();
  }

  void setSafetyRemindersEnabled(bool value) {
    _safetyRemindersEnabled = value;
    notifyListeners();
  }

  void setAutoHideExpired(bool value) {
    _autoHideExpired = value;
    notifyListeners();
  }

  void resetSampleData() {
    _donations = SampleData.initialDonations();
    _notifications = SampleData.initialNotifications();
    _searchQuery = '';
    _selectedCategory = null;
    _onlyAvailableOnHome = false;
    notifyListeners();
  }

  // Simple multi-language helper for Settings language selector
  String t(String key) {
    const translations = {
      'en': {
        'home': 'Home',
        'status': 'Status',
        'modules': 'Navigate',
        'alerts': 'Alerts',
        'profile': 'Profile',
        'availableFood': 'Available Food Donations',
        'addDonation': 'Donate Food',
        'searchHint': 'Search by food name or location...',
        'settings': 'Settings',
        'about': 'About FoodShare',
        'notifications': 'Notifications',
        'errorPage': 'Error Recovery',
      },
      'hi': {
        'home': 'होम',
        'status': 'स्थिति',
        'modules': 'नेविगेशन',
        'alerts': 'सूचनाएं',
        'profile': 'प्रोफ़ाइल',
        'availableFood': 'उपलब्ध भोजन दान',
        'addDonation': 'भोजन दान करें',
        'searchHint': 'भोजन या स्थान से खोजें...',
        'settings': 'सेटिंग्स',
        'about': 'फ़ूडशेयर के बारे में',
        'notifications': 'अलर्ट और अपडेट',
        'errorPage': 'त्रुटि सुधार',
      },
      'es': {
        'home': 'Inicio',
        'status': 'Estado',
        'modules': 'Módulos',
        'alerts': 'Alertas',
        'profile': 'Perfil',
        'availableFood': 'Donaciones Disponibles',
        'addDonation': 'Donar Comida',
        'searchHint': 'Buscar por comida o ubicación...',
        'settings': 'Ajustes',
        'about': 'Acerca de FoodShare',
        'notifications': 'Notificaciones',
        'errorPage': 'Recuperación',
      },
    };
    return translations[_languageCode]?[key] ??
        translations['en']?[key] ??
        key;
  }
}

class AppStateScope extends InheritedNotifier<AppState> {
  const AppStateScope({
    super.key,
    required AppState notifier,
    required super.child,
  }) : super(notifier: notifier);

  static AppState of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppStateScope>();
    assert(scope != null, 'No AppStateScope found in widget tree');
    return scope!.notifier!;
  }
}
