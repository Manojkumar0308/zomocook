import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/load_career/load_career_states.dart';

import 'load_career_service.dart';

class LoadCareerCubit extends Cubit<LoadCareerStates> {
  LoadCareerCubit() : super(LoadCareerInitial());
  Future<void> fetchCareer({
    required BuildContext context,
    required String tab,
  }) async {
    try {
      emit(LoadCareerLoading());
      final response = await LoadCareerService.loadCareer(
        context: context,
        tab: tab,
      );
      if (response != null && response.status == true) {
        emit(LoadCareerSuccess(loadCareerModel: response));
      }
    } catch (e) {
      emit(LoadCareerError(err: e.toString()));
    }
  }
}
