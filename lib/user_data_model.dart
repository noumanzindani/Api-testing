class UserResponse {
  final bool status;
  final String message;
  final User? data;

  UserResponse({
    required this.status,
    required this.message,
    this.data,
  });

  factory UserResponse.fromJson(Map<String, dynamic> json) {
    return UserResponse(
      status: json['status'] ?? false,
      message: json['message'] ?? "",
      data: json['data'] != null ? User.fromJson(json['data']) : null,
    );
  }
}

class User {
  final int id;
  final String? roleId;
  final String role;
  final String name;
  final String email;
  final String? phoneNumber;
  final String? profileImage;
  final String? bio;
  final String? city;
  final String? state;
  final String? country;
  final int hasActiveSubscription;
  final int paymentStatus;
  final int notificationsEnabled;
  final String status;

  User({
    required this.id,
    this.roleId,
    required this.role,
    required this.name,
    required this.email,
    this.phoneNumber,
    this.profileImage,
    this.bio,
    this.city,
    this.state,
    this.country,
    required this.hasActiveSubscription,
    required this.paymentStatus,
    required this.notificationsEnabled,
    required this.status,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      roleId: json['role_id']?.toString(),
      role: json['role'] ?? "",
      name: json['name'] ?? "",
      email: json['email'] ?? "",
      phoneNumber: json['phone_number'],
      profileImage: json['profile_image'],
      bio: json['bio'],
      city: json['city'],
      state: json['state'],
      country: json['country'],
      hasActiveSubscription: json['hasActiveSubscription'] ?? 0,
      paymentStatus: json['payment_status'] ?? 0,
      notificationsEnabled: json['notifications_enabled'] ?? 0,
      status: json['status'] ?? "",
    );
  }
}
