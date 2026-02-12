import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import 'model/my_application_model.dart';

class MyApplicationService {
  static Future<MyApplicationModel?> myApplicationApi(BuildContext context,String type)async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.applicationHistory;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"candidate_id": userId.toString(),'type' : type};
      final response  = await api.post(url, context,body:body, headers: headers);
      print('myapplication response ---->$response');
      return MyApplicationModel.fromJson(response);
    }catch(e){
      print('error in myapplication-----> $e');
    }
    return null;
  }
}