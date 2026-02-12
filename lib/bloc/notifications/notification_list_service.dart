import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/notification_model.dart';

class NotificationListService {
  static Future<NotificationList?> notificationList({
    required BuildContext context,
  }) async {
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.notifications;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response  = await api.get(url, context, headers: headers);
      print('notification response ---->$response');
      return NotificationList.fromJson(response);
    }catch(e){
      print('error in notifications-----> $e');
    }
    return null;

  }

}
