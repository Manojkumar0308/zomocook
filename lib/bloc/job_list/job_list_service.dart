import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/job_list/model/job_list_model.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class JobListService {
  static Future<JobListModel?> jobListApi(
       BuildContext context,String? cityId,String? jobTypeId,String? jobCategoryId,String? jobPositionId,String? experienceRangeId,String? salaryRangeId,int? page,int? limit,String type)async{
    ApiServiceDio api = ApiServiceDio();
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.jobList;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body ={
        "candidate_id": userId.toString(),
        "type": type,
        "job_title": "",

        "city_id": cityId ??"",
        "job_type_id": jobTypeId??"",
        "job_category_id": jobCategoryId??"",
        "job_position_id": jobPositionId??"",
        "experience_range_id": experienceRangeId??"",
        "salary_range_id": salaryRangeId??"",
        "page_no": page.toString(),
        "per_page_record": limit.toString()
      };
      final response  = await api.post(url, context,body: body, headers: headers);
      return JobListModel.fromJson(response);
    }catch(e){
      print('job list exception $e');
      return null;
    }

  }

}