import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import 'slider_service.dart';
import 'slider_states.dart';

class SliderCubit extends Cubit<SliderStates>{
  SliderCubit() : super(SliderInitialStates());
  int currentIndex = 0;
  Future<void> getSliderList({required BuildContext context})async{
    try{
      emit(SliderLoadingStates());
      final response = await SliderService.sliderListApi(context: context);
      if(response!=null && response.status==true){
        currentIndex = 0;
        emit(SliderSuccessStates(response));
      }else{
        emit(SliderErrorStates(response?.message??'Something went wrong'));
      }

    }catch(e){
      emit(SliderErrorStates(e.toString()));
    }
  }
  void updateCurrentIndex(int index) {
    currentIndex = index;


    if (state is SliderSuccessStates) {
      final successState = state as SliderSuccessStates;


      emit(SliderSuccessStates(successState.sliderListModel));
    }
  }

 }



class OnBoardCubit extends Cubit<int> {
  OnBoardCubit() : super(0); // initial index = 0

  void updateIndex(int index) {
    emit(index);
  }

  void next(int totalLength) {
    if (state < totalLength - 1) {
      emit(state + 1);
    }
  }

  void skip(int totalLength) {
    emit(totalLength - 1);
  }
}