import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../errors/error_States.dart';
import '../errors/error_cubit.dart';
import 'reschedule_service.dart';
import 'reschedule_states.dart';

class RescheduleCubit extends Cubit<RescheduleStates> {
  RescheduleCubit() : super(RescheduleInitialStates()) {
    print('🔥 RescheduleCubit CREATED ${hashCode}');
  }

  Future<void> reschedule(
    BuildContext context,
    String demoId,
    String date,
    String time,
    String remark,
  ) async {
    try {
      emit(RescheduleLoadingStates());
      final response = await RescheduleService.demoRescheduleApi(
        context,
        demoId,
        date,
        time,
        remark,
      );
      if (response != null && response.status == true) {
        print('✅ Success state emitted successfully');
        emit(RescheduleSuccessStates(response));
      } else {
        emit(
          RescheduleErrorStates(response?.message ?? 'Something went wrong'),
        );
      }
    } catch (e) {
      emit(RescheduleErrorStates(e.toString()));
    }
  }

  Future<void> acceptDemo(BuildContext context, String demoId) async {
    try {
      emit(RescheduleLoadingStates());
      final response = await RescheduleService.acceptDemoApi(context, demoId);
      if (response != null && response.status == true) {
        emit(RescheduleSuccessStates(response));
        Fluttertoast.showToast(msg: response.message.toString());
      } else {
        emit(
          RescheduleErrorStates(response?.message ?? 'Something went wrong'),
        );
      }
    } catch (e) {
      emit(RescheduleErrorStates(e.toString()));
    }
  }
}
