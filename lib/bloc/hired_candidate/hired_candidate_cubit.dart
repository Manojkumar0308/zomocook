import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'hired_candidate_service.dart';
import 'hired_candidate_states.dart';


class HiredCandidateCubit extends Cubit<HiredCandidateStates>{
  HiredCandidateCubit():super(HiredCandiInitial());

  Future<void> fetchHiredCandidate({required BuildContext context})async{
    try{
    final response = await   HiredCandidateService.getHiredCandidate(context: context);
    if(response!=null && response.status==true){
      emit(HiredCandiSuccess(response));
    }else{
      emit(HiredCandiError(response!.message.toString()));
    }

    }catch(e){
      emit(HiredCandiError(e.toString()));
    }
  }
}