part of 'reschedule_demo_cubit_bloc.dart';

class RescheduleDemoCubitBlocState extends Equatable {
  final String? selectedTime;
  const RescheduleDemoCubitBlocState({this.selectedTime});


  RescheduleDemoCubitBlocState copyWith({String? selectedTime}) {
    return RescheduleDemoCubitBlocState(selectedTime: selectedTime ?? this.selectedTime);
  }

  @override
  List<Object?> get props => [selectedTime];
}
