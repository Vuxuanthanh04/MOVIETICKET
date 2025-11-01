import '../entities/user.dart';

abstract class UserRepository {
  Future<UserEntity?> getUserById(String id);
  Future<void> saveUser(UserEntity user);
}
