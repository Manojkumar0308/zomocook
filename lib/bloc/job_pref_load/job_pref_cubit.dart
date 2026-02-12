import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'job_pref_service.dart';
import 'job_pref_states.dart';

class JobPrefCubit extends Cubit<JobPrefStates>{
  JobPrefCubit() : super(JobPrefInitial());
  String? salary;
  String? experience;
Future<void> getJob({required BuildContext context,required String tab})async{
  try{
    emit(JobPrefLoading());
    final response = await JobPrefService.fetchJobPref(context: context, tab: tab);
    if(response!=null && response.status==true){
      emit(JobPrefSuccess(response));
    }else{
      emit(JobPrefError('Something went wrong'));
    }
  }catch(e){
    emit(JobPrefError(e.toString()));

  }
}
}