import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_detail/job_detail_model.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';

class JobDetailService {
  Future<JobDetailModel?> jobDetailApi({
    required BuildContext context,
    required String jobId,
    required String jobPosId,
  }) async {
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobDetail;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"job_id": jobId, "job_position_id": jobPosId};
      final response = await api.post(url, context, body: body, headers: headers);
      print('response------>$response');
      return JobDetailModel.fromJson(response);
    }catch(e){
      print('error----->$e');
      return null;
    }
  }
}
