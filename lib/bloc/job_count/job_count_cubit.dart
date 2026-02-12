import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_count/model/job_count_model.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import 'job_count_service.dart';
import 'job_count_states.dart';


class JobCountCubit extends Cubit<JobCountStates>{
  JobCountCubit():super(JobCountInitialStates());
  JobCountModel? jobCountModelModel;
  bool isLoading = false;
  Future<void> getJobCount({required BuildContext context}) async {
    setLoading(true);
    try{
      emit(JobCountLoadingStates());
      final response = await JobCountService.jobCountApi(context: context);
      if(response!=null && response.status==true){
updateModel(response);
        emit(JobCountSuccessStates(response));

      }else{
      
        emit(JobCountErrorStates(response?.message??'Something went wrong'));
      }
    }catch(e){
      setLoading(false);
      emit(JobCountErrorStates(e.toString()));
    }
  }
  void updateModel(JobCountModel response){
    jobCountModelModel = response;
    SharePreference.setRecommendedCount = jobCountModelModel?.recommendedJobsCount.toString()??'0';
    SharePreference.setAllJobCount = jobCountModelModel?.allJobsCount.toString()??'0';
    SharePreference.setSavedJobCount = jobCountModelModel?.savedJobsCount.toString()??'0';
    emit(JobCountSuccessStates(response));
  }
  void setLoading(bool value) {
    isLoading = value;
    emit(ChangeState());
  }
}