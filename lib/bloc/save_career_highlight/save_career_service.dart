import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';

class SaveCareerService {
  static Future<CommonResponseModel?> saveCareer({
    required BuildContext context,
    required String tab,

    required String aboutMe,
    required List<String> career_highlights,
    required List<String> why_choose_me,
  }) async {
    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;

      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();

      final body = {
        "id": userId.toString(),
        "tab": tab,
        "about_me": aboutMe,

        "career_highlights": career_highlights,

        "why_choose_me": why_choose_me,
      };

      final response = await api.post(
        url,
        context,
        body: body,

        headers: {
          "Authorization": "Bearer $token",
          "Accept": "application/json",
        },
      );
      debugPrint('Response of save career: $response');

      return CommonResponseModel.fromJson(response);
    } catch (e, stackTrace) {
      debugPrint('Error in save career: $e');
      debugPrint('StackTrace: $stackTrace');
      return CommonResponseModel(status: false, message: e.toString());
    }
  }
}
