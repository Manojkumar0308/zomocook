import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

part 'otp_event.dart';
part 'otp_state.dart';

class OtpBloc extends Bloc<OtpEvent, OtpState> {
  Timer? _timer;
  OtpBloc() : super(TimerRunningState(30)) {
    on<StartTimerEvent>(_onStartTimer);
    on<TickEvent>(_onTick);
    on<ResendOtpEvent>(_onResendOtp);
    add(StartTimerEvent());
  }

  void _onStartTimer(StartTimerEvent event, Emitter<OtpState> emit) {
    _timer?.cancel();

    int counter = 30;

    emit(TimerRunningState(counter));

    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      counter--;

      if (counter <= 0) {
        timer.cancel();
        add(TickEvent(0));
      } else {
        add(TickEvent(counter));
      }
    });
  }

  void _onTick(TickEvent event, Emitter<OtpState> emit) {
    if (event.seconds == 0) {
      emit(const TimerCompletedState());
    } else {
      emit(TimerRunningState(event.seconds));
    }
  }

  void _onResendOtp(ResendOtpEvent event, Emitter<OtpState> emit) {
    add(StartTimerEvent());
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
