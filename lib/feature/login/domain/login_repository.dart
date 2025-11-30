import '../data/login_dto.dart';

abstract class AuthRepository {
  Future<UserDataModel?> loginWithUserName(String email, String password);

  Future<UserDataModel?> loginInViaFabric(String msToken);
}
