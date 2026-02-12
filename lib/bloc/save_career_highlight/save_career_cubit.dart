import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/save_career_highlight/save_career_state.dart';

import 'save_career_service.dart';

class SaveCareerCubit extends Cubit<SaveCareerState> {
  SaveCareerCubit() : super(SaveCareerInitial());
  Future<void> saveCareerCubit({
    required BuildContext context,
    required String tab,

    required String aboutMe,
    required List<String> career_highlights,
    required List<String> why_choose_me,
  }) async {
    try {
      emit(SaveCareerLoading());
      final response = await SaveCareerService.saveCareer(
        context: context,
        tab: tab,
        aboutMe: aboutMe,
        career_highlights: career_highlights,
        why_choose_me: why_choose_me,
      );
      if (response != null && response.status == true) {
        emit(SaveCareerSuccess(commonResponseModel: response));
      } else {
        emit(SaveCareerError(err: response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(SaveCareerError(err: e.toString()));
    }
  }
}
