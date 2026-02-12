import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/web_settings_model.dart';

class WebSettingsService {
  static Future<WebSettingModel?> webSettings(BuildContext context) async {
    ApiServiceDio api = ApiServiceDio();
    final url = ApiEndpoints.baseUrl + ApiEndpoints.webSettings;
    final token = context.read<LoginCubit>().bearerToken;
    final headers = {"Authorization": "Bearer $token"};
    final response  = await api.get(url, context, headers: headers);
    return WebSettingModel.fromJson(response);
  }
}