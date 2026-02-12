import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import 'job_type_model.dart';

class JobTypeService {
  static Future<JobTypeModel?> jobTypeApi(BuildContext context) async {
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobType;
      final token = context.read<LoginCubit>().bearerToken;
      // final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final response = await api.get(url, context, headers: headers);
      print('Job type Response: ${jsonEncode(response)}');
      return JobTypeModel.fromJson(response);
    }catch(e){
      print('exception in job type $e');
      return null;
    }

  }
}
