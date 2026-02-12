import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'load_skill_service.dart';
import 'load_skill_states.dart';


class LoadSkillCubit extends Cubit<LoadSkillStates>{
  LoadSkillCubit() : super(LoadSkillInitial());
Future<void> getSkill({required BuildContext context})async{
  try{
    emit(LoadSkillLoading());
    final response = await LoadSkillService.fetchSkills(context: context,tab: 'skills');
    if(response!=null && response.status==true){
      emit(LoadSkillSuccess(response));
    }else{
      emit(LoadSkillError('Something went wrong'));
    }


  }catch(e){
    emit(LoadSkillError('$e' ?? 'Something went wrong'));
    debugPrint('load skill cubit exception $e');

  }
}
}