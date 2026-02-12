import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';

class SaveJobService {
 static Future<CommonResponseModel?> saveJob({
    required BuildContext context,
    required String tab,

    required String job_category,
    required String job_type,
    required String preferred_cities,
    required String job_positions,
    required String current_salary,
    required String expected_salary,
    required String total_experience,
    required String experience_type,



  }) async {
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "id":userId.toString(),
        "tab":tab,

        "job_category":job_category,
        "job_type":job_type,
        "preferred_cities":preferred_cities,
        "job_positions":job_positions,
        "current_salary":current_salary,
        "expected_salary":expected_salary,
        "total_experience":total_experience,
        "experience_type":experience_type,
        };

      final  response = await api.post(
        url,context,body: body,


          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },


      );


      return CommonResponseModel.fromJson(response);
    }

    catch(e,stackTrace){
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return CommonResponseModel(status: false, message: e.toString());
    }
  }
}

