import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_position/job_pos_model.dart';
import 'package:zomocook_user/bloc/job_position/job_position_states.dart';

import '../text_update_cubit/text_update_cubit.dart';
import 'job_position_service.dart';

class JobPositionCubit extends Cubit<JobPositionStates>{
  JobPositionCubit(): super(JobPositionInitialState());
  Future<void> jobPositionApi(BuildContext context)async{
    try{
      emit(JobPositionLoadingState());
      final response = await JobPositionService.jobPosApi(context);
      if(response != null && response.status == true){
        emit(JobPositionSuccessState(response));

      }else{
        emit(JobPositionErrorState(response?.message ?? 'Something went wrong'));
      }
    }catch(e){
      emit(JobPositionErrorState('$e'));
    }
  }
}

class JobPosMultiCubit extends Cubit<List<SelectedItem>> {
  JobPosMultiCubit() : super([]);

  void toggle(int id, String name) {
    if (state.any((e) => e.id == id)) {
      emit(state.where((e) => e.id != id).toList());
    } else {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }
  void add(int id, String name) {
    if (!state.any((e) => e.id == id)) {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }
  void removeById(int id) {
    emit(state.where((e) => e.id != id).toList());
  }


  void clear() => emit([]);
}