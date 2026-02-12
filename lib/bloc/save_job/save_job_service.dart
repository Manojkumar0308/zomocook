import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class SaveJobServiceBookMark {
  static Future<CommonResponseModel?> saveJobs({required BuildContext context,required String id})async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveJob;

      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "id": id,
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
      debugPrint('Response of save career: $response');

      return CommonResponseModel.fromJson(response);
    }catch(e){
      debugPrint('Error in save job: $e');
      return CommonResponseModel(status: false, message: e.toString());

    }
  }
}