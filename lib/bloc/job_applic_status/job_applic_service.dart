import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'job_appli_status_model.dart';

class JobApplicationService {
  static Future<JobApplicationStageModel?> getApplicationStatus({required BuildContext context}) async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobAppStatus;
      final token = context.read<LoginCubit>().bearerToken;

      ApiServiceDio api = ApiServiceDio();

      final headers = {'Authorization': 'Bearer $token'};
      final response = await api.get(
        url,
        context,
        headers: headers,
      );

      return JobApplicationStageModel.fromJson(response);

    }catch(e){
      debugPrint('Exception in hired candidate $e');
      return null;
    }
  }
}