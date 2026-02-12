import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'exp_range_service.dart';
import 'exp_range_states.dart';


class ExperienceRangeCubit extends Cubit<ExperienceRangeState>{
  ExperienceRangeCubit():super(ExperienceRangeInitialState());
  Future<void> expRange(BuildContext context)async{
    try{
      emit(ExperienceRangeLoadingState());
      final response = await ExperienceRangeService.expRangeApi(context);
      if(response != null && response.status == true){
        emit(ExperienceRangeSuccessState(response));

      }else{
        emit(ExperienceRangeErrorState(response?.message ?? 'Something went wrong'));
      }
    }catch(e){
      emit(ExperienceRangeErrorState('$e'));
    }
  }
}