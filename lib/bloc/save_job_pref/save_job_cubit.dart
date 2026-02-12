import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'save_job_pref_states.dart';
import 'save_job_service.dart';

class SaveJobCubit extends Cubit<SaveJobPrefStates> {
  SaveJobCubit() : super(SaveJobPrefInitialState());
  Future<void> saveJob({
    required BuildContext context,
    required String tab,

    required String job_category,
    required String job_type,
    required String preferred_cities,
    required String job_positions,
    required String current_salary,
    required String expected_salary,
    required String total_experience,
    required String experience_type,
  }) async {
    try {
      emit(SaveJobPrefLoadingState());
      final response = await SaveJobService.saveJob(
        context: context,
        tab: tab,
        job_category: job_category,
        job_type: job_type,
        preferred_cities: preferred_cities,
        job_positions: job_positions,
        current_salary: current_salary,
        expected_salary: expected_salary,
        total_experience: total_experience,
        experience_type: experience_type,
      );
      if(response!=null && response.status==true){
        emit(SaveJobPrefSuccessState(response));
      }else{
        emit(SaveJobPrefErrorState(response?.message??'Something went wrong'));
      }


    } catch (e) {
      emit(SaveJobPrefErrorState(e.toString()));
      debugPrint('Error in save job cubit: $e');
    }
  }
}
