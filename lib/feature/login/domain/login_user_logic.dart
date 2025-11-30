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
      print("Ranjith: token loginInViaFabric ${response.toString()}");

      var result = UserMapper.fromResult(response.result.first);
      return LoginSuccess(result);
    } else {
      return LoginFailure("auth failed");
    }
  }

  /// Microsoft login
  Future<LoginState> loginViaMicrosoft() async {
    //  try {
    print("Ranjith: loginViaMicrosoft started ");

    String? token = await msalService.signIn();
    print("Ranjith: token returned from signIn $token");

    if (token != null && token.isNotEmpty) {
      LoginState result = await loginInViaFabric(token);
      return result ?? LoginFailure("Microsoft login failed: null result");
    } else {
      return LoginFailure("Microsoft login failed or cancelled");
    }
    }

  /* catch (e, st) {
      final errorMessage = e?.toString() ?? "Unknown error during MS login";
      print("Ranjith: loginViaMicrosoft catch $errorMessage");
      print(st);
      return LoginFailure(errorMessage);
    }
  }*/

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