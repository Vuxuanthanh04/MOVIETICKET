import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/user.dart';

class UserModel {
  final String id;
  final String email;
  final String? name;
  final String? avatarUrl;
  final bool isAdmin;

  UserModel({
    required this.id,
    required this.email,
    this.name,
    this.avatarUrl,
    this.isAdmin = false,
  });

  factory UserModel.fromEntity(UserEntity e) => UserModel(
    id: e.id,
    email: e.email,
    name: e.name,
    avatarUrl: e.avatarUrl,
    isAdmin: e.isAdmin,
  );

  UserEntity toEntity() => UserEntity(
    id: id,
    email: email,
    name: name,
    avatarUrl: avatarUrl,
    isAdmin: isAdmin,
  );

  factory UserModel.fromDoc(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    return UserModel(
      id: doc.id,
      email: data['email'] ?? '',
      name: data['name'] as String?,
      avatarUrl: data['avatarUrl'] as String?,
      isAdmin: data['isAdmin'] ?? false,
    );
  }

  Map<String, dynamic> toMap() => {
    'email': email,
    'name': name,
    'avatarUrl': avatarUrl,
    'isAdmin': isAdmin,
  };
}
