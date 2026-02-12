import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'job_detail_service.dart';
import 'job_detail_states.dart';

class JobDetailCubit extends Cubit<JobDetailStates> {
  JobDetailCubit() : super(JobDetailInitialState());
  String errmsg = 'Failed to load data';
  String jobStatus = '';

  Future<void> jobDetail({
    required BuildContext context,
    required String jobId,
    required String jobPosId,
  }) async {

    try{
      emit(JobDetailLoadingState());
      final response = await JobDetailService().jobDetailApi(context: context, jobId: jobId, jobPosId: jobPosId);
      print('response------>$response');
      if(response!=null){
        emit(JobDetailSuccessState(jobDetailModel: response));
      }else{
        emit(JobDetailErrorState(error: response?.message ??"Failed to load data"));
        errmsg = response?.message ??"Failed to load data";
      }

    }catch(e){
      emit(JobDetailErrorState(error: errmsg));
    }
  }

  void resetState() {
    emit(JobDetailInitialState());
  }

  void updateJobStatus(String value) {
    jobStatus = value;
    emit(ChangeState());
  }
}
