abstract class LogoutState {}

class LogoutInitialState extends LogoutState {}

class LogoutLoadingState extends LogoutState {}

class LogoutSuccessState extends LogoutState {
  final Map<String, dynamic> logoutResp;

  LogoutSuccessState({required this.logoutResp});
}

class LogoutErrorState extends LogoutState {
  final String logoutRespError;

  LogoutErrorState({required this.logoutRespError});
}

class LogoutExceptionState extends LogoutState {
  final String logoutResp;

  LogoutExceptionState({required this.logoutResp});
}
