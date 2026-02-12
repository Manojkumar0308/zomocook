import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/my_application/model/my_application_model.dart';

import 'my_application_service.dart';
import 'my_application_states.dart';

class MyApplicationCubit extends Cubit<MyApplicationStates> {
  MyApplicationCubit() : super(MyApplicationInitialState());
  String jobType = '';
  bool isLoading = false;
  MyApplicationModel? myApplicationModel;
  List<MyApplicationData> applicationList = [];
  Future<void> myApplication(BuildContext context) async {
    setIsLoading(true);
    try {
      emit(MyApplicationLoadingState());
      final response = await MyApplicationService.myApplicationApi(context,jobType);
      if (response != null && response.status == true) {
        updateApplicationModel(response);
        setIsLoading(false);
        emit(MyApplicationSuccessState(response));
      } else {
        setIsLoading(false);
        emit(
          MyApplicationErrorState(response?.message ?? 'Something went wrong'),
        );
      }
    } catch (e) {
      setIsLoading(false);
      emit(MyApplicationErrorState('$e' ?? 'Something went wrong'));
    }
  }


  void updateApplicationModel(MyApplicationModel model){
    myApplicationModel = model;
    applicationList = myApplicationModel!.data!;
    emit(ChangeState());
  }
  void updateJobType(String value){
    jobType = value;
    emit(ChangeState());
  }
  void setIsLoading(bool value){
    isLoading = value;
    emit(ChangeState());
  }
}
