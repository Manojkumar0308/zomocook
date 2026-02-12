import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'hired_candidate_model.dart';

class HiredCandidateService {
  static Future<HiredCandidateModel?> getHiredCandidate({required BuildContext context}) async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.recentHiredCandidate;
      final token = context.read<LoginCubit>().bearerToken;

      ApiServiceDio api = ApiServiceDio();

      final headers = {'Authorization': 'Bearer $token'};
      final response = await api.get(
        url,
        context,
        headers: headers,
      );

      return HiredCandidateModel.fromJson(response);

    }catch(e){
      debugPrint('Exception in hired candidate $e');
      return null;
    }
  }
}