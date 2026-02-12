part of 'otp_bloc.dart';

abstract class OtpState {
  final int seconds;
  const OtpState(this.seconds);
}

class TimerRunningState extends OtpState {
  const TimerRunningState(super.seconds);
}

class TimerCompletedState extends OtpState {
  const TimerCompletedState() : super(0);
}
