import 'package:path/path.dart';
import 'package:zomocook_user/bloc/demo-list/model/demo_list_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class DemoListService {
  static Future<DemoListModel?> demoListApi({required BuildContext context})async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.demoList;
      final token = context.read<LoginCubit>().bearerToken;
     final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"candidate_id": "$userId"};
      final response  = await api.post(url, context,body:body, headers: headers);
      print('demolist response ---->$response');
      return DemoListModel.fromJson(response);
    }catch(e){
      print('error in demoList-----> $e');
    }
    return null;
  }
}