import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'web_settings_service.dart';
import 'web_settings_state.dart';


class WebSettingCubit extends Cubit<WebSettingsState>{
  WebSettingCubit(): super(WebSettingInitialState());

  Future<void> webSettings(BuildContext context) async {
    try{
      emit(WebSettingLoadingState());
      final result = await WebSettingsService.webSettings(context);
      if (result != null && result.status == true) {
        AppContact.phoneNo = result.data.phoneNo ?? '';
        AppContact.whatsappNo = result.data.whatsappNo ?? '';
        emit(WebSettingSuccessState(result));
      }else{
        emit(WebSettingErrorState(result?.message??'No Data Found'));
      }
    }catch(e){
      String errorMessage = 'Something went wrong';
      if (e is DioException) {
        if (e.response != null &&
            e.response?.data != null &&
            e.response?.data['message'] != null) {
          errorMessage = e.response!.data['message'];
        } else if (e.message != null) {
          errorMessage = e.message!;
        }
      } else {
        errorMessage = e.toString();
      }
      emit(WebSettingErrorState( errorMessage));
    }
  }
    }

class AppContact {
  static String phoneNo = '';
  static String whatsappNo = '';
}