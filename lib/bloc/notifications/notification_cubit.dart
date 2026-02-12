import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zomocook_user/bloc/notifications/notification_states.dart';

import 'model/notification_model.dart';
import 'notification_list_service.dart';

class NotificationCubit extends Cubit<NotificationStates> {
  NotificationCubit() : super(NotificationInitialState());

  Future<void> notifications(BuildContext context) async {
    try {
      emit(NotificationLoadingState());
      final NotificationList? response =
      await NotificationListService.notificationList(context: context);

      if (response != null && response.status == true) {

        emit(NotificationSuccessState(notificationList: response));
      } else {
        emit(
          NotificationErrorState(
            error: response?.message ?? 'No notifications found',
          ),
        );
      }
    } catch (e) {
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
      emit(NotificationErrorState(error: errorMessage));
    }
  }
}
