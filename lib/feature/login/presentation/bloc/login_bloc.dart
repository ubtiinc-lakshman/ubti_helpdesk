import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/login_user_logic.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginUserLogic loginUserLogic;

  LoginBloc({required this.loginUserLogic}) : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());
      try {
        final userState = await loginUserLogic.loginWithUserName(
          event.email,
          event.password,
        );
        emit(userState);
      } catch (e) {
        emit(LoginFailure(e.toString()));
      }
    });

    on<MSLoginButtonPressed>((event, emit) async {
      emit(LoginLoading());
      try {
        final userState = await loginUserLogic.loginViaMicrosoft();
        emit(userState);
      } catch (e) {
        final errorMessage = e?.toString() ?? 'Unknown error occurred';
        print("ranjith on<MSLoginButtonPressed> :$errorMessage");
        emit(LoginFailure(errorMessage));
      }
    });
  }
}
