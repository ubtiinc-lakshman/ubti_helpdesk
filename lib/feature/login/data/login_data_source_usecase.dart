import 'login_dto.dart';

abstract class AuthRemoteDataSource {
  Future<UserDataModel?> login(String email, String password);

  Future<UserDataModel?> loginInViaFabric(String msToken);
}
