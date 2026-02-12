import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'salary_range_service.dart';
import 'salary_range_states.dart';

class SalaryRangeCubit extends Cubit<SalaryRangeStates> {
  SalaryRangeCubit() : super(SalaryRangeInitialState());
  Future<void> salaryRange(BuildContext context) async {
    try {
      emit(SalaryRangeLoadingState());
      final response = await SalaryRangeService.salaryRangeApi(context);
      if (response != null && response.status == true) {
        emit(SalaryRangeSuccessState(response));
      } else {
        emit(
          SalaryRangeErrorState(response?.message ?? 'Something went wrong'),
        );
      }
    } catch (e) {
      emit(SalaryRangeErrorState('$e'));
    }
  }
}
