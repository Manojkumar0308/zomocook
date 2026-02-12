abstract class LoginState {}
class LoginInitialState extends LoginState{}
class LoginLoadingState extends LoginState{}
class LoginSuccessState extends LoginState{
  final Map<String,dynamic> loginResponse;

  LoginSuccessState(this.loginResponse);
}
class LoginErrorState extends LoginState{
  final Map<String,dynamic> loginResponse;

  LoginErrorState(this.loginResponse);
}

class LoginExceptionState extends LoginState{
  final String error;

  LoginExceptionState(this.error);
}
