import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';

class LogoutService {
  static Future<dynamic> logout({
    required BuildContext context,
    required String id,
  }) async {
    ApiServiceDio api = ApiServiceDio();
    final url = ApiEndpoints.baseUrl + ApiEndpoints.logout;
    final token = context.read<LoginCubit>().bearerToken;
    final headers = {"Authorization": "Bearer $token"};
    final body = {"id": id};
    return await api.post(url, context, body: body, headers: headers);
  }
}
