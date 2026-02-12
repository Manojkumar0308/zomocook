import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/save_skill/save_skill_states.dart';

import 'save_skill_services.dart';



class SaveSkillCubit extends Cubit<SaveSkillStates> {
  SaveSkillCubit() : super(SaveSkillInitialState());
  Future<void> saveSkill({
    required BuildContext context,
    required String tab,

    required String cooking_preference,
    required String skill_category,
    required Map<String,dynamic> skills,
  }) async {
    try {
      emit(SaveSkillLoadingState());
      final response = await SaveSkillService.saveSkill(
        context: context,
        tab: tab,
        cooking_preference: cooking_preference,
        skill_category: skill_category,
        skills: skills,
      );
      if(response!=null && response.status==true){
        emit(SaveSkillSuccessState(response));
      }else{
        emit(SaveSkillErrorState(response?.message??'Something went wrong'));
      }


    } catch (e) {
      emit(SaveSkillErrorState(e.toString()));
      debugPrint('Error in save skill cubit: $e');
    }
  }
}
