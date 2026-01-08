
enum UserRole { user, admin }

enum Permission {
  viewProfile,
  editSettings,
  manageUsers,
}


class User {
  User({required this.name, required this.email, required this.id, required this.role, required this.permissions});

  final String name;
  final String email;

  final String id;
  final UserRole role;
  final Set<Permission> permissions;
}