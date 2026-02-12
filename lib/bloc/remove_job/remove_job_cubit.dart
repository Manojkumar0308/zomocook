import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/remove_job/remove_job_states.dart';

import 'remove_job_service.dart';

class RemoveJobCubit extends Cubit<RemoveJobStates> {
  RemoveJobCubit() : super(RemoveJobInitial());

  Future<void> removeJobCubit({
    required BuildContext context,
    required job_id,required job_position_id, required String job_position_table_id,
  }) async {
    try {
      emit(RemoveJobLoading(int.parse(job_position_table_id)));
      final response = await RemoveJobService.removeJobs(
        context: context, job_id: job_id, job_position_id: job_position_id, job_position_table_id: job_position_table_id,
       
      );
      if (response != null && response.status == true) {
        emit(RemoveJobSuccess(response));
      } else {
        emit(RemoveJobError(response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(RemoveJobError(e.toString()));
    }
  }
}
