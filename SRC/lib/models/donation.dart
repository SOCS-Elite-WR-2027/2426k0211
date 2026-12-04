import 'package:flutter/material.dart';

enum DonationCategory {
  cookedMeals,
  freshProduce,
  bakery,
  packagedGoods,
  dairyAndBeverages,
}

extension DonationCategoryX on DonationCategory {
  String get label {
    switch (this) {
      case DonationCategory.cookedMeals:
        return 'Cooked Meals';
      case DonationCategory.freshProduce:
        return 'Fresh Produce';
      case DonationCategory.bakery:
        return 'Bakery & Bread';
      case DonationCategory.packagedGoods:
        return 'Packaged Goods';
      case DonationCategory.dairyAndBeverages:
        return 'Dairy & Beverages';
    }
  }

  IconData get icon {
    switch (this) {
      case DonationCategory.cookedMeals:
        return Icons.dinner_dining_rounded;
      case DonationCategory.freshProduce:
        return Icons.eco_rounded;
      case DonationCategory.bakery:
        return Icons.bakery_dining_rounded;
      case DonationCategory.packagedGoods:
        return Icons.inventory_2_rounded;
      case DonationCategory.dairyAndBeverages:
        return Icons.local_drink_rounded;
    }
  }
}

enum DietaryType {
  vegetarian,
  vegan,
  nonVegetarian,
}

extension DietaryTypeX on DietaryType {
  String get label {
    switch (this) {
      case DietaryType.vegetarian:
        return 'Vegetarian';
      case DietaryType.vegan:
        return 'Vegan';
      case DietaryType.nonVegetarian:
        return 'Non-Vegetarian';
    }
  }

  Color get indicatorColor {
    switch (this) {
      case DietaryType.vegetarian:
        return const Color(0xFF2E7D32);
      case DietaryType.vegan:
        return const Color(0xFF00796B);
      case DietaryType.nonVegetarian:
        return const Color(0xFFC62828);
    }
  }
}

enum StorageCondition {
  keepHot,
  refrigerated,
  roomTemperature,
}

extension StorageConditionX on StorageCondition {
  String get label {
    switch (this) {
      case StorageCondition.keepHot:
        return 'Keep Hot (>60°C)';
      case StorageCondition.refrigerated:
        return 'Refrigerated (<5°C)';
      case StorageCondition.roomTemperature:
        return 'Sealed Room Temp';
    }
  }

  String get safetyTip {
    switch (this) {
      case StorageCondition.keepHot:
        return 'Consume within 4 hours or reheat above 74°C before serving.';
      case StorageCondition.refrigerated:
        return 'Transport in insulated cooler bags and keep below 5°C.';
      case StorageCondition.roomTemperature:
        return 'Keep sealed in dry, clean food-grade containers away from sunlight.';
    }
  }
}

enum DonationStatus {
  available,
  pending,
  accepted,
  collected,
  completed,
}

extension DonationStatusX on DonationStatus {
  String get label {
    switch (this) {
      case DonationStatus.available:
        return 'Available';
      case DonationStatus.pending:
        return 'Pending';
      case DonationStatus.accepted:
        return 'Accepted';
      case DonationStatus.collected:
        return 'Collected';
      case DonationStatus.completed:
        return 'Completed';
    }
  }

  int get stepIndex {
    switch (this) {
      case DonationStatus.available:
        return 0;
      case DonationStatus.pending:
        return 1;
      case DonationStatus.accepted:
        return 2;
      case DonationStatus.collected:
        return 3;
      case DonationStatus.completed:
        return 4;
    }
  }
}

class Donation {
  final String id;
  final String foodName;
  final DonationCategory category;
  final DietaryType dietaryType;
  final String quantity;
  final int estimatedServings;
  final String donorName;
  final String donorType;
  final String donorPhone;
  final String location;
  final DateTime preparedAt;
  final DateTime collectionDeadline;
  final StorageCondition storageCondition;
  final String safetyNotes;
  final bool hygieneConfirmed;
  final DonationStatus status;
  final String? requestedBy;
  final String? requesterPhone;
  final String? pickupEta;
  final DateTime? updatedAt;

  const Donation({
    required this.id,
    required this.foodName,
    required this.category,
    required this.dietaryType,
    required this.quantity,
    required this.estimatedServings,
    required this.donorName,
    required this.donorType,
    required this.donorPhone,
    required this.location,
    required this.preparedAt,
    required this.collectionDeadline,
    required this.storageCondition,
    required this.safetyNotes,
    required this.hygieneConfirmed,
    required this.status,
    this.requestedBy,
    this.requesterPhone,
    this.pickupEta,
    this.updatedAt,
  });

  bool get isExpired =>
      DateTime.now().isAfter(collectionDeadline) &&
      status == DonationStatus.available;

  bool get isExpiringSoon {
    if (status != DonationStatus.available) return false;
    final diff = collectionDeadline.difference(DateTime.now());
    return !diff.isNegative && diff.inHours <= 3;
  }

  String get remainingTimeLabel {
    final diff = collectionDeadline.difference(DateTime.now());
    if (diff.isNegative) {
      return 'Deadline passed';
    }
    if (diff.inMinutes < 60) {
      return '${diff.inMinutes}m left';
    }
    if (diff.inHours < 24) {
      final mins = diff.inMinutes % 60;
      return '${diff.inHours}h ${mins}m left';
    }
    final days = diff.inDays;
    return '$days ${days == 1 ? 'day' : 'days'} left';
  }

  Donation copyWith({
    String? id,
    String? foodName,
    DonationCategory? category,
    DietaryType? dietaryType,
    String? quantity,
    int? estimatedServings,
    String? donorName,
    String? donorType,
    String? donorPhone,
    String? location,
    DateTime? preparedAt,
    DateTime? collectionDeadline,
    StorageCondition? storageCondition,
    String? safetyNotes,
    bool? hygieneConfirmed,
    DonationStatus? status,
    String? requestedBy,
    String? requesterPhone,
    String? pickupEta,
    DateTime? updatedAt,
  }) {
    return Donation(
      id: id ?? this.id,
      foodName: foodName ?? this.foodName,
      category: category ?? this.category,
      dietaryType: dietaryType ?? this.dietaryType,
      quantity: quantity ?? this.quantity,
      estimatedServings: estimatedServings ?? this.estimatedServings,
      donorName: donorName ?? this.donorName,
      donorType: donorType ?? this.donorType,
      donorPhone: donorPhone ?? this.donorPhone,
      location: location ?? this.location,
      preparedAt: preparedAt ?? this.preparedAt,
      collectionDeadline: collectionDeadline ?? this.collectionDeadline,
      storageCondition: storageCondition ?? this.storageCondition,
      safetyNotes: safetyNotes ?? this.safetyNotes,
      hygieneConfirmed: hygieneConfirmed ?? this.hygieneConfirmed,
      status: status ?? this.status,
      requestedBy: requestedBy ?? this.requestedBy,
      requesterPhone: requesterPhone ?? this.requesterPhone,
      pickupEta: pickupEta ?? this.pickupEta,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}
