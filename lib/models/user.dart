class AppUser {
  final String name;
  final String email;
  final String role;

  AppUser({
    required this.name,
    required this.email,
    required this.role,
  });

  bool get isAdmin => role == 'admin';
  bool get isOperator => role == 'operator';
}
