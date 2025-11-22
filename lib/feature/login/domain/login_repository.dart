import 'login_model.dart';

abstract class AuthRepository {
  Future<UserModelEntity> login(String email, String password);
}
