import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_model.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_state.dart';
import 'package:zomocook_user/bloc/job_count/job_count_states.dart' hide ChangeState;

import '../text_update_cubit/text_update_cubit.dart';
import 'job_category_service.dart';

class JobCatCubit extends Cubit<JobCatState> {
  JobCatCubit() : super(JobCatInitialState());
  JobCategoryResponse? jobCatResponse;
  List<JobCategoryData> catDataList = [];
  Future<void> jobCatApi(BuildContext context) async {
    emit(JobCatLoadingState());
    try {
      final response = await JobCategory.jobCategoryApi(context);
      if (response != null && response.status == true) {
        updateCatModel(response);
        emit(JobCatSuccessState(response));
      } else {
        emit(JobCatErrorState(response?.message??'Something went wrong'));
      }

    } catch (e) {
      emit(JobCatExceptionState(e.toString()));

    }
  }

  void updateCatModel(JobCategoryResponse model){
    jobCatResponse = model;
    catDataList = jobCatResponse!.data!;
    emit(ChangeState());
  }
}
class JobCategoryMultiCubit extends Cubit<List<SelectedItem>> {
  JobCategoryMultiCubit() : super([]);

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
