import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import 'model/job_count_model.dart';

class JobCountService {
  static Future<JobCountModel?> jobCountApi({
    required BuildContext context,
  }) async {
    try {
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobCountList;
      final token = context.read<LoginCubit>().bearerToken;

      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
        "Content-Type": "application/json",
      };
      debugPrint('user id is $userId');
      debugPrint('token is $token');
      final response = await api.post(url, context, headers: headers,body: {
        'candidate_id' : userId.toString()
      });

      debugPrint('response in jobcount $response');

      return JobCountModel.fromJson(response);
    } catch (e,stackTrace) {
      debugPrint('error in job Count api $e and stackTrace is $stackTrace');
      return null;
    }
  }
}
