import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/service/dio_service.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import 'reschedule_model.dart';

class RescheduleService {
  static Future<DemoRescheduleModel?> demoRescheduleApi(
    BuildContext context,
    String demoId,
    String date,
    String time,
    String remark,
  ) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.demoReschedule;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body = {
        "candidate_id": "$userId",
        "demo_id": demoId,
        "date": date,
        "time": time,
        "remark": remark,
      };
      final response = await apiServiceDio.post(
        url,
        context,
        body: body,
        headers: headers,
      );
      print("reschedule response --->$response");
      return DemoRescheduleModel.fromJson(response);
    } catch (e) {
      print('error in reschedule--->$e');
      return null;
    }
  }

  static Future<DemoRescheduleModel?> acceptDemoApi(
    BuildContext context,
    String demoId,
  ) async {
    try {
      ApiServiceDio apiServiceDio = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.demoConfirm;
      final token = context.read<LoginCubit>().bearerToken;

      final headers = {"Authorization": "Bearer $token"};
      final body = {"id": demoId};
      final response = await apiServiceDio.post(
        url,
        context,
        body: body,
        headers: headers,
      );
      print("democonfirm response --->$response");
      return DemoRescheduleModel.fromJson(response);
    } catch (e) {
      print('error in demo confirm--->$e');
      return null;
    }
  }
}
