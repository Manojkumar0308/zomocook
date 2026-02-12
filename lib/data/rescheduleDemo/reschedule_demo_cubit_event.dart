part of 'reschedule_demo_cubit_bloc.dart';

sealed class RescheduleDemoCubitEvent {}

class SelectTimeEvent extends RescheduleDemoCubitEvent {
  final String time;
  SelectTimeEvent(this.time);
}
