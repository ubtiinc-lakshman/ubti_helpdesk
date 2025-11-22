import '../domain/login_model.dart';
import '../domain/login_repository.dart';
import 'login_data_source_usecase.dart';
import 'login_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;

  AuthRepositoryImpl(this.remote);

  @override
  Future<UserModelEntity> login(String email, String password) async {
    // Wait for the remote call
    final userData = await remote.login(email, password); // UserDataModel

    // Take the first result from the list
    final firstResult = userData.result.first;

    // Map to domain entity
    return UserMapper.fromResult(firstResult);
  }
}

class UserMapper {
  static UserModelEntity fromResult(Result model) {
    return UserModelEntity(
      name: "${model.firstName} ${model.lastName}",
      email: model.emailAddress,
    );
  }
}
