import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'job_applic_service.dart';
import 'job_application_status_states.dart';

class JobApplicationStatusCubit extends Cubit<JobApplicationStatusStates>{
  JobApplicationStatusCubit():super(JobStatusListInitial());

  Future<void> getList({required BuildContext context})async{
    try{
      emit(JobStatusListLoading());
      final response = await JobApplicationService.getApplicationStatus(context: context);
      if(response!=null && response.status==true){
        emit(JobStatusListSuccess(response));
      }else{
        emit(JobStatusListError(response?.message??'Something went wrong'));
      }

    }catch(e){
      emit(JobStatusListError(e.toString()));
    }
  }
}