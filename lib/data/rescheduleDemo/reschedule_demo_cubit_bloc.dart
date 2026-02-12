import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'reschedule_demo_cubit_event.dart';
part 'reschedule_demo_cubit_state.dart';

class RescheduleDemoCubitBloc
    extends Bloc<RescheduleDemoCubitEvent, RescheduleDemoCubitBlocState> {
  RescheduleDemoCubitBloc() : super(RescheduleDemoCubitBlocState()) {
    on<SelectTimeEvent>(_onSelectTimeEvent);
  }

  void _onSelectTimeEvent(SelectTimeEvent event, Emitter<RescheduleDemoCubitBlocState> emit) {
    emit(state.copyWith(selectedTime: event.time));
  }
}
