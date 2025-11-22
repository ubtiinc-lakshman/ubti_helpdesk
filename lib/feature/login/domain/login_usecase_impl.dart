import 'login_model.dart';
import 'login_repository.dart';

class LoginUser {
  final AuthRepository repository;

  LoginUser(this.repository);

  Future<UserModelEntity> call(String email, String password) {
    return repository.login(email, password);
  }
}
