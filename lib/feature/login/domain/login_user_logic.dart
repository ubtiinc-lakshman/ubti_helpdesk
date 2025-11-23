import '../../../services/microsoft_auth_service.dart';
import '../data/login_dto.dart';
import '../presentation/bloc/login_state.dart';
import 'login_model.dart';
import 'login_repository.dart';

class LoginUserLogic {
  final AuthRepository repository;
  final MicrosoftAuthService msalService;

  LoginUserLogic(this.repository, this.msalService);

  Future<LoginState> loginWithUserName(String email, String password) async {
    var response = await repository.loginWithUserName(email, password);
    if (response != null) {
      var result = UserMapper.fromResult(response.result.first);
      return LoginSuccess(result);
    } else {
      return LoginFailure("auth failed");
    }
  }

  Future<LoginState> loginInViaFabric(String msToken) async {
    var response = await repository.loginInViaFabric(msToken);
    if (response != null) {
      var result = UserMapper.fromResult(response.result.first);
      return LoginSuccess(result);
    } else {
      return LoginFailure("auth failed");
    }
  }

  /// Microsoft login
  Future<LoginState> loginViaMicrosoft() async {
    try {
      final token = await msalService.signIn(); // MSAL safely initialized
      if (token != null) {
        // Optionally fetch user info from your backend using token
        return loginInViaFabric(token); // or pass UserDataModel
      } else {
        return LoginFailure("Microsoft login failed");
      }
    } catch (e) {
      return LoginFailure(e.toString());
    }
  }

  Future<void> logoutMicrosoft() async {
    await msalService.signOut();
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
