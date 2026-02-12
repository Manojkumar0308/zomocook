import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/delete_account/del_reason_Pmodel.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class DeleteAccountService{
  static Future<DelReasonModel?> fetchDelReason({
    required BuildContext context,

  }) async {
    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.delReason;
      final token = context.read<LoginCubit>().bearerToken;
      ApiServiceDio api = ApiServiceDio();
    final response=  await api.get(url, context, headers: {'Authorization': 'Bearer $token'});
      return DelReasonModel.fromJson(response);

    }catch(e){

      debugPrint('del reason exception  $e');
      return null;
    }

  }

  static Future<CommonResponseModel?> fetchDel({
    required BuildContext context,
    required String reason,
    required String remark
  }) async {
    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.deleteAccount;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final body = {"candidate_id": userId.toString(), "reason": reason,"reason_remark":remark};
      final headers = {'Authorization': 'Bearer $token'};
      final response = await api.post(
        url,
        context,
        body: body,
        headers: headers,
      );
      return CommonResponseModel.fromJson(response);

    }catch(e){

      debugPrint('del account exception  $e');
      return null;
    }

  }
}