import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'demo_list_service.dart';
import 'demo_list_states.dart';


class DemoListCubit  extends Cubit<DemoListStates>{
  DemoListCubit():super(DemoListInitialState());
  String msg = 'Something went wrong';
  Future<void> demoList({required BuildContext context}) async{
    try{
      emit(DemoListLoadingState());
      final response = await DemoListService.demoListApi(context: context);
      if(response!=null && response.status==true){

        emit(DemoListSuccessState(demoListModel: response));
        msg = response.message??'Something went wrong';
      }else{
        emit(DemoListErrorState(err: response?.message??'Something went wrong'));
        msg = response?.message??'Something went wrong';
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

      emit(DemoListErrorState(err: msg));


    }

    }
  }
