import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RescheduleDateTimeState {
  final DateTime? selectedDate;
  final TimeOfDay? selectedTime;

  RescheduleDateTimeState({
    this.selectedDate,
    this.selectedTime,
  });

  RescheduleDateTimeState copyWith({
    DateTime? selectedDate,
    TimeOfDay? selectedTime,
  }) {
    return RescheduleDateTimeState(
      selectedDate: selectedDate ?? this.selectedDate,
      selectedTime: selectedTime?? this.selectedTime,
    );
  }
}

class RescheduleDateTimeCubit extends Cubit<RescheduleDateTimeState> {
  RescheduleDateTimeCubit() : super(RescheduleDateTimeState());

  void setDate(DateTime date) {
    emit(state.copyWith(selectedDate: date));
  }

  void setTime(TimeOfDay time) {
    emit(state.copyWith(selectedTime: time));
  }

  void resetDateTime() {
    emit(RescheduleDateTimeState(
      selectedDate: null,
      selectedTime: null,
    ));
  }
}
