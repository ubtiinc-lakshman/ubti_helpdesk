import '../domain/login_repository.dart';
import 'login_data_source_usecase.dart';
import 'login_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserDataModel?> loginInViaFabric(String msToken) async {
    // Wait for the remote call
    final userData = await remote.loginInViaFabric(msToken); // UserDataModel

    if (userData != null) {
      return userData;
    } else {
      return null;
    }
  }

  @override
  Future<UserDataModel?> loginWithUserName(
      String email, String password) async {
    // Wait for the remote call
    final userData = await remote.login(email, password); // UserDataModel

    // Take the first result from the list
    if (userData != null) {
      // Map to domain entity
      return userData;
    } else {
      return null;
    }
  }
}

