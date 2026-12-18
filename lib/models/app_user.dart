class AppUser {
  static const String roleCustomer = 'pelanggan';
  static const String roleOwner = 'pemilik';

  final int? id;
  final String name;
  final String email;
  final String phone;
  final String role;

  const AppUser({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
  });

  bool get isOwner => role == roleOwner;

  factory AppUser.fromMap(Map<String, dynamic> map) => AppUser(
        id: map['id'] as int?,
        name: map['name'] as String,
        email: map['email'] as String,
        phone: map['phone'] as String,
        role: map['role'] as String,
      );

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'email': email,
        'phone': phone,
        'role': role,
      };
}
