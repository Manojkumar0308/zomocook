import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/save_work_exp/save_work_exp_state.dart';

import 'save_work_exp_service.dart';

class SaveWorkExpCubit extends Cubit<SaveWorkExpStates>{
  SaveWorkExpCubit():super(SaveWorkExpInitialState());

  Future<void> saveExpCubit({
    required BuildContext context,
    required String tab,
    required String prev_company_name,
    required String prev_workplace_type,
    required String prev_role,
    required String prev_work_duration,
    required String prev_work_duration_type,
    required String prev_reason,
    required List<String>? expTitle,
     required List<String>? expDetail,
     required List<String>? positions,
     required List<String>? fromDuration,
     required List<String>? toDuration,
     required List<String>? eduTitle,
     required List<String>? eduDetail,
     
     required List<String>? edufromDuration,
     required List<String>? edutoDuration,

    
    
    })async{
      try{
        emit(SaveWorkExpLoadingState());
        final response = await SaveWorkExpService.saveWorkExp(context: context, tab: tab, prev_company_name: prev_company_name, prev_workplace_type: prev_workplace_type, prev_role: prev_role, prev_work_duration: prev_work_duration, prev_work_duration_type: prev_work_duration_type, prev_reason: prev_reason, expTitle: expTitle, expDetail: expDetail, positions: positions, fromDuration: fromDuration, toDuration: toDuration, eduTitle: eduTitle, eduDetail: eduDetail, edufromDuration: edufromDuration, edutoDuration: edutoDuration);
        if(response!=null && response.status==true){
          emit(SaveWorkExpSuccessState(response));
        }else{
          emit(SaveWorkExpErrorState(response?.message??'Something went wrong'));
        }
      }catch(e){
        emit(SaveWorkExpErrorState('$e'));
      }
    }
}