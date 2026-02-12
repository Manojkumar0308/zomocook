import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_type/job_type_model.dart';

import 'package:zomocook_user/bloc/job_type/job_type_states.dart';

import '../text_update_cubit/text_update_cubit.dart';
import 'job_type_service.dart';

class JobTypeCubit extends Cubit<JobTypeState> {
  JobTypeCubit() : super(JobTypeInitialState());
  JobTypeModel? jobTypeResponse;
  List<JobTypeData> jobTypeList = [];
  Future<void> jobTypeApi(BuildContext context) async {
    emit(JobTypeLoadingState());
    try {
      final response = await JobTypeService.jobTypeApi(context);
      if (response != null) {
        updateCatModel(response);
        emit(JobTypeSuccessState(response));
      } else {
        emit(JobTypeErrorState(response?.message??'Something went wrong'));
      }

    } catch (e) {
      emit(JobTypeExceptionState(e.toString()));

    }
  }
  void updateCatModel(JobTypeModel model){
    jobTypeResponse = model;
    jobTypeList = jobTypeResponse!.data!;
    emit(ChangeState());
  }
}
class JobTypeMultiCubit extends Cubit<List<SelectedItem>> {
  JobTypeMultiCubit() : super([]);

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
