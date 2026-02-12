import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../services/save_tabs_services/save_basic.dart';
import '../states/tabs_states.dart';

class SaveBasicCubit extends Cubit<SaveBasicStates> {
  SaveBasicCubit() : super(SaveBasicInitialState());
  Future<void> saveBasic({
    required BuildContext context,
    required String tab,
    required String name,
    required String email_id,
    required String phone_no,
    required String alt_phone_no,
    required String age,
    required String dob,
    required String gender,
    required String marital_status,
    required String state_id,
    required String city_id,
    required String address,
    required String languages,
    required File? profileImage,
  }) async {
    try {
      emit(SaveBasicLoadingState());
      final response = await SaveBasic.saveBasic(
        context: context,
        tab: tab,
        name: name,
        email_id: email_id,
        phone_no: phone_no,
        alt_phone_no: alt_phone_no,
        age: age,
        dob: dob,
        gender: gender,
        marital_status: marital_status,
        state_id: state_id,
        city_id: city_id,
        address: address,
        languages: languages,
        profileImage: profileImage,
      );
      if(response!=null && response.status==true){
        emit(SaveBasicSuccessState(response));
      }else{
        emit(SaveBasicErrorState(response?.message??'Something went wrong'));
      }

    } catch (e, stackTrace) {
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      emit(SaveBasicErrorState(e.toString()));
    }
  }
}
