import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_cubit.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';
import 'package:zomocook_user/service/dio_service.dart';

import '../../utils/api_endpoints.dart';
import '../tabs_bloc/models/common_response.dart';

class SaveWorkExpService {
  static Future<CommonResponseModel?> saveWorkExp({
    required BuildContext context,
    required String tab,
    required String prev_company_name,
    required String prev_workplace_type,
    required String prev_role,
    required String prev_work_duration,
    required String prev_work_duration_type,
    required String prev_reason,
    required List<String>? expTitle,
     required List<String>? expDetail,
     required List<String>? positions,
     required List<String>? fromDuration,
     required List<String>? toDuration,
     required List<String>? eduTitle,
     required List<String>? eduDetail,
     
     required List<String>? edufromDuration,
     required List<String>? edutoDuration,

    
    
    })async{
      try{
          final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final body = {
  "id": userId.toString(),
  "tab": tab,
  "prev_company_name": prev_company_name,
  "prev_workplace_type": prev_workplace_type,
  "prev_role": prev_role,
  "prev_work_duration": prev_work_duration,
  "prev_work_duration_type": prev_work_duration_type,
  "prev_reason": prev_reason,

  "experience": {
    "Work": {
      "title": expTitle,
      "detail": expDetail,
      "position": positions,
      "from_duration": fromDuration,
      "to_duration": toDuration
    },

    "Education": {
      "title": eduTitle,
      "detail": eduDetail,
      "position": [
        null,
        null
      ],
      "from_duration": edufromDuration,
      "to_duration": edutoDuration
    }
  }
};

  final  response = await api.post(
        url,context,body: body,


          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },


      );


      return CommonResponseModel.fromJson(response);

      }catch(e){
        debugPrint('exceptionin save work exp $e');
        return null;
      }
    }
}