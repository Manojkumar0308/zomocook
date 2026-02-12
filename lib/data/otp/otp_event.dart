part of 'otp_bloc.dart';

abstract class OtpEvent {}

class StartTimerEvent extends OtpEvent {}

class TickEvent extends OtpEvent {
  final int seconds;
  TickEvent(this.seconds);
}

class ResendOtpEvent extends OtpEvent {}
