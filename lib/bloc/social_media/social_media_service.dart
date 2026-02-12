import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/social_media/load_social_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';

class SocialMediaService {
  static Future<CommonResponseModel?> saveSocial({
    required BuildContext context,
    required String tab,

    required List<String> social_type,
    required List<String> social_url,






  }) async {
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "id":userId.toString(),
        "tab":tab,

        "social_type":social_type,
        "social_url":social_url,

      };

      final  response = await api.post(
        url,context,body: body,


        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },


      );
      debugPrint('Response of save social: $response');


      return CommonResponseModel.fromJson(response);
    }

    catch(e,stackTrace){
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return CommonResponseModel(status: false, message: e.toString());
    }
  }

  static Future<LoadSocialModel?> loadSocialData({ required BuildContext context,
    required String tab,
  })async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.tabForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final response = await api.post(url, context,body: {
        "id":userId.toString(),
        "tab":tab
      }, headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      });
      if(response!=null){
        return LoadSocialModel.fromJson(response);
      }else{
        return null;
      }

    }catch(e){
      debugPrint('Error in loading Social Data: $e');
      return null;
    }
  }
}