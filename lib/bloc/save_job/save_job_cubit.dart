import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'save_job_service.dart';
import 'save_job_states.dart';


class SaveJobCubits extends Cubit<SaveJobStates>{
  SaveJobCubits():super(SaveJobInitial());
  Future<void> saveJobCubit({required BuildContext context,required String id})async{
    try{
      emit(SaveJobLoading());
final response = await SaveJobServiceBookMark.saveJobs(context: context,id: id);
if(response!=null && response.status==true){
  emit(SaveJobSuccess(response));
}else{
  emit(SaveJobError(response?.message??'Something went wrong'));
}


    }catch(e){
      emit(SaveJobError(e.toString()));
    }
  }
}