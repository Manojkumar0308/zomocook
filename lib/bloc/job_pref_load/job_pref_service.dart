import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/basic_tab_model.dart';

import '../../../service/dio_service.dart';
import '../../../utils/api_endpoints.dart';

import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import 'job_pref_model.dart';

class JobPrefService {

  static Future<JobProfileModel?> fetchJobPref({required BuildContext context,required String tab})async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.tabForm;
      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final body = {
        "id":userId.toString(),
        "tab":tab
      };
      final headers =  {'Authorization': 'Bearer $token',};
      final response  = await api.post(url, context,body: body, headers: headers);
      if (response is Map<String, dynamic>) {
        return JobProfileModel.fromJson(response);
      } else {
        debugPrint('Unexpected response type: ${response.runtimeType}');
        return null;
      }

    }catch(e,stackTrace){
      debugPrint('tab api exception in $tab $e ');
      debugPrint('═══════════════════════════════════════════════');
      debugPrint('tab api exception in $tab');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      debugPrint('═══════════════════════════════════════════════');
      return null;
    }
  }
}