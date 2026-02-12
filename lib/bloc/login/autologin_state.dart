abstract class AutoLoginState {}
class AutoLoginInitialState extends AutoLoginState{}
class AutoLoginLoadingState extends AutoLoginState{}
class AutoLoginSuccessState extends AutoLoginState{
  final Map<String,dynamic> autoLoginResponse;

  AutoLoginSuccessState(this.autoLoginResponse);
}
class AutoLoginErrorState extends AutoLoginState{
  final Map<String,dynamic> autoLoginResponse;

  AutoLoginErrorState(this.autoLoginResponse);
}

class AutoLoginExceptionState extends AutoLoginState{
  final String error;

  AutoLoginExceptionState(this.error);
}
