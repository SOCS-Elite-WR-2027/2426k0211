enum UserRole {
  donor,
  ngo,
}

extension UserRoleX on UserRole {
  String get label {
    switch (this) {
      case UserRole.donor:
        return 'Food Donor';
      case UserRole.ngo:
        return 'NGO / Recipient';
    }
  }

  String get subtitle {
    switch (this) {
      case UserRole.donor:
        return 'Individual, Restaurant, Hotel or Caterer';
      case UserRole.ngo:
        return 'NGO, Shelter or Community Volunteer';
    }
  }
}

class UserProfile {
  final String id;
  final String name;
  final String organization;
  final String email;
  final String phone;
  final String location;
  final UserRole role;
  final String bio;

  const UserProfile({
    required this.id,
    required this.name,
    required this.organization,
    required this.email,
    required this.phone,
    required this.location,
    required this.role,
    required this.bio,
  });

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return 'FS';
    if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
    return (parts.first[0] + parts.last[0]).toUpperCase();
  }

  UserProfile copyWith({
    String? id,
    String? name,
    String? organization,
    String? email,
    String? phone,
    String? location,
    UserRole? role,
    String? bio,
  }) {
    return UserProfile(
      id: id ?? this.id,
      name: name ?? this.name,
      organization: organization ?? this.organization,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      location: location ?? this.location,
      role: role ?? this.role,
      bio: bio ?? this.bio,
    );
  }
}
