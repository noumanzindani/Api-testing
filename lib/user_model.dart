class User {
  final int id;
  final String role;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? profileImage;
  final String? addressOne;
  final String? city;
  final String? state;
  final String? country;
  final String status;
  final List<String> skills;

  User({
    required this.id,
    required this.role,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.profileImage,
    this.addressOne,
    this.city,
    this.state,
    this.country,
    required this.status,
    required this.skills,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      role: json['role'] ?? '',
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      phoneNumber: json['phone_number'],
      profileImage: json['profile_image'],
      addressOne: json['address_one'] ?? '',
      city: json['city'],
      state: json['state'],
      country: json['country'],
      status: json['status'] ?? '',
      skills: List<String>.from(json['skills'] ?? []),
    );
  }
}
