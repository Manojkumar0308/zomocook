import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'job_cat_model.dart';

class JobCategory {
  static Future<JobCategoryResponse?> jobCategoryApi(BuildContext context) async {
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobCategory;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final response = await api.get(url, context, headers: headers);
      return JobCategoryResponse.fromJson(response);
    }catch(e){
      print('exception in $e');
      return null;
    }

  }
}
