abstract class MatchOtpState {}
class MatchOtpInitialState extends MatchOtpState{}
class MatchOtpLoadingState extends MatchOtpState{}
class MatchOtpSuccessState extends MatchOtpState{
  final Map<String,dynamic> matchOtpResponse;

  MatchOtpSuccessState(this.matchOtpResponse);
}
class MatchOtpErrorState extends MatchOtpState{
  final Map<String,dynamic> matchOtpResponse;

  MatchOtpErrorState(this.matchOtpResponse);
}

class MatchOtpExceptionState extends MatchOtpState{
  final String error;

  MatchOtpExceptionState(this.error);
}
