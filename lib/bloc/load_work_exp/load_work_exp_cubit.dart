import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/load_work_exp/load_work_exp_service.dart';

import 'load_work_state.dart';

class WorkLoadExpCubit extends Cubit<WorkLoadExpState>{
  WorkLoadExpCubit():super(WorkLoadExpInitial());
  Future<void> getWorkExp(
    {required BuildContext context,required String tab}
  )async{
    try{
      emit(WorkLoadExpLoading());
      final response = await WorkLoadExperienceService.fetchWorkExp(context: context, tab: tab);
      if(response!=null && response.status==true){
        emit(WorkLoadExpSuccess(workExperienceLoadModel: response));
      }
    }catch(e){
      emit(WorkLoadExpError(err: '$e'));
    }
  }
  
}