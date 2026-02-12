import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/demo_detail/demo_detail_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class DemoDetailService {
  static Future<DemoDetailModel?> demoDetailApi(BuildContext context ,String demoId)async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.demoListDetail;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      final headers = {"Authorization": "Bearer $token"};
      final body = {"candidate_id": "$userId","demo_id":"$demoId"};
      final response  = await api.post(url, context,body:body, headers: headers);
      print('demodetail response ---->$response');
      return DemoDetailModel.fromJson(response);
    }catch(e){
      print('error in demodetail-----> $e');
    }
    return null;
  }
  }
