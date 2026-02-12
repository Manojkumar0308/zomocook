import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/exp_range_model.dart';

class ExperienceRangeService {
  static Future<ExperienceRangeModel?> expRangeApi(BuildContext context)async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.expRange;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response  = await api.get(url, context, headers: headers);
      return ExperienceRangeModel.fromJson(response);
    }catch(e){
      debugPrint('error in expRangeApi $e');
      return null;
    }

  }
}