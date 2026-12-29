class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
    required this.phone,
    required this.address,
    required this.gender,
    required this.birthDate,
    this.borrowerScore = 98,
    this.isVerified = true,
  });

  final String name;
  final String email;
  final String phone;
  final String address;
  final String gender;
  final DateTime birthDate;
  final int borrowerScore;
  final bool isVerified;

  String get formattedBirthDate {
    final mm = birthDate.month.toString().padLeft(2, '0');
    final dd = birthDate.day.toString().padLeft(2, '0');
    final yyyy = birthDate.year.toString();
    return '$mm/$dd/$yyyy';
  }

  UserProfile copyWith({
    String? name,
    String? email,
    String? phone,
    String? address,
    String? gender,
    DateTime? birthDate,
  }) {
    return UserProfile(
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      address: address ?? this.address,
      gender: gender ?? this.gender,
      birthDate: birthDate ?? this.birthDate,
      borrowerScore: borrowerScore,
      isVerified: isVerified,
    );
  }

  static final UserProfile defaultProfile = UserProfile(
    name: 'Zela',
    email: 'zelafrisda@gmail.com',
    phone: '+62 812-3456-7890',
    address: 'Jl. Kemang Raya No. 12, Jakarta Selatan',
    gender: 'Perempuan',
    birthDate: DateTime(1998, 4, 18),
  );
}
