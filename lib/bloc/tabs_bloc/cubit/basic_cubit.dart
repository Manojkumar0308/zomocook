import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/tabs_services.dart';
import '../states/tabs_states.dart';

class BasicCubit extends Cubit<TabsBasicStates>{
  BasicCubit() : super(BasicInitialState());

  Future<void> getBasic({required BuildContext context, required String tab})async{
    try{
      emit(BasicLoadingState());
final response = await TabService.fetchBasic(context: context,tab: tab);
if(response!=null && response.status==true){
  emit(BasicSuccessState(response));
}else{
  emit(BasicErrorState('Something went wrong'));
}
    }catch(e){
      emit(BasicErrorState('$e' ?? 'Something went wrong'));
      debugPrint('basic cubit exception $e');
    }
  }
}