import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/apply_job/apply_job_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class ApplyJobService {
  static Future<ApplyJobModel?> applyJobApi({required BuildContext context, required String jobId,required String jobTypeId,required String jobCatId, required String jobPosId,required String jobPosTableId})async{

    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.applyJob;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body = {
        "job_id": jobId,
        "job_type_id": jobTypeId,
        "job_category_id": jobCatId,
        "job_position_id": jobPosId,
        "job_position_table_id": jobPosTableId,
        "candidate_id": userId.toString()
      };
      final response = await api.post(url, context, body: body, headers: headers);
      return ApplyJobModel.fromJson(response);
    }catch(e){
      print('error apply Job----->$e');
      return null;
    }


  }
}