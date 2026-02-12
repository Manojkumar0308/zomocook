import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';

class RemoveJobService {
  static Future<CommonResponseModel?> removeJobs({required BuildContext context,required job_id,required job_position_id, required String job_position_table_id,})async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.removeJob;

      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "job_id": job_id,
        "job_position_id":job_position_id,
        "job_position_table_id":job_position_table_id,
        "candidate_id": userId.toString(),

      };

      final response = await api.post(
        url,
        context,
        body: body,

        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      debugPrint('Response of remove job: $response');

      return CommonResponseModel.fromJson(response);
    }catch(e){
      debugPrint('Error in remove job: $e');
      return CommonResponseModel(status: false, message: e.toString());

    }
  }
}