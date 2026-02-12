import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';

class SaveSkillService {
  static Future<CommonResponseModel?> saveSkill({
    required BuildContext context,
    required String tab,

    required String cooking_preference,
    required String skill_category,
    required Map<String,dynamic> skills,





  }) async {
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "id":userId.toString(),
        "tab":tab,

        "cooking_preference":cooking_preference,
        "skill_category":skill_category,
        "skills":skills,
      };

      final  response = await api.post(
        url,context,body: body,


        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },


      );
      debugPrint('Response of save skill: $response');


      return CommonResponseModel.fromJson(response);
    }

    catch(e,stackTrace){
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return CommonResponseModel(status: false, message: e.toString());
    }
  }
}

