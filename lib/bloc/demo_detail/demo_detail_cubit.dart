import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'demo_detail_service.dart';
import 'demo_detail_states.dart';


class DemoDetailCubit extends Cubit<DemoDetailStates> {
  DemoDetailCubit():super(DemoDetailInitialState());
  String msg = 'Something went wrong';
  Future<void> demoDetail(BuildContext context,String demoId)async{
    try{
      emit(DemoDetailLoadingState());
      final response = await DemoDetailService.demoDetailApi(context,demoId);
      if(response!=null && response.status==true){
        emit(DemoDetailSuccessState(response));
      }else{
        emit(DemoDetailErrorState(response?.message ??'Something went wrong'));
      }
    }catch(e){
      if (e is DioException) {
        if (e.response != null &&
            e.response?.data != null &&
            e.response?.data['message'] != null) {
          msg = e.response!.data['message'];
        } else if (e.message != null) {
          msg = e.message!;
        }
      } else {
        msg = e.toString();
      }
      emit(DemoDetailErrorState( msg));
    }

  }
}