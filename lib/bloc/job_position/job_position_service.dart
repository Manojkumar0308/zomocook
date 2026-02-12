import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_position/job_pos_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';

class JobPositionService {
  static Future<JobPositionModel?> jobPosApi(BuildContext context)async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobPositions;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response  = await api.get(url, context, headers: headers);
      return JobPositionModel.fromJson(response);
    }catch(e){
      debugPrint('error in jobPosApi $e');
      return null;
    }

  }
}