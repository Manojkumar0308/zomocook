import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'salary_range_model.dart';

class SalaryRangeService {
  static Future<SalaryRangeModel?> salaryRangeApi(BuildContext context)async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.salaryRange;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response  = await api.get(url, context, headers: headers);
      return SalaryRangeModel.fromJson(response);
    }catch(e){
      debugPrint('error in jobPosApi $e');
      return null;
    }

  }
}