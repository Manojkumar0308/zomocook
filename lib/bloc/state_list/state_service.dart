import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';

import 'package:zomocook_user/utils/api_endpoints.dart';

import '../../service/dio_service.dart';
import 'model/state_model.dart';

class StateListService {
  static final ApiServiceDio _apiService = ApiServiceDio();

  static Future<List<StateModel>> fetchStateList({
    required BuildContext context,
    required String keyword,

    int pageNo = 1,
    int perPageRecord = 10,
  }) async {
    final url = ApiEndpoints.baseUrl + ApiEndpoints.stateList;
    final token = context.read<LoginCubit>().bearerToken;
    final response = await _apiService.post(
      url,
      context,
      headers: {'Authorization': 'Bearer $token','Content-Type':'application/json'},
      body: {
        'keyword': keyword,
        'page_no': pageNo.toString(),
        'per_page_record': perPageRecord.toString(),
      },
    );

    if (response != null && response['status'] == true) {
      final List list = response['data'];

      return list.map((e) => StateModel.fromJson(e)).toList();
    }

    return [];
  }
}
