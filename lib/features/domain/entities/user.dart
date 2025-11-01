import 'package:meta/meta.dart';

@immutable
class UserEntity {
  final String id;
  final String email;
  final String? name;
  final String? avatarUrl;
  final bool isAdmin;

  const UserEntity({
    required this.id,
    required this.email,
    this.name,
    this.avatarUrl,
    this.isAdmin = false,
  });
}
