import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import 'cooking_skills_model.dart';
import 'skills_by_cat.dart';

class CookingSkillService {
  static Future<SkillsPrefModel?> fetchSkills({
    required BuildContext context,
    required String tab,
  }) async {
    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.tabForm;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final body = {"id": userId.toString(), "tab": tab};
      final headers = {'Authorization': 'Bearer $token'};
      final response = await api.post(
        url,
        context,
        body: body,
        headers: headers,
      );
      debugPrint('Skills response $response');
      return SkillsPrefModel.fromJson(response);
    } catch (e, stackTrace) {
      debugPrint('tab api exception in $tab $e ');
      debugPrint('═══════════════════════════════════════════════');
      debugPrint('tab api exception in $tab');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      debugPrint('═══════════════════════════════════════════════');
      return null;
    }
  }

  //Skills by category

  static Future<SkillsByCatModel?> fetchSkillsByCat({
    required BuildContext context,
    required String id,
  }) async {
    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.skillsByCat;
      final token = context.read<LoginCubit>().bearerToken;

      ApiServiceDio api = ApiServiceDio();
      final body = {"id": id};
      final headers = {'Authorization': 'Bearer $token'};
      final response = await api.post(
        url,
        context,
        body: body,
        headers: headers,
      );
      debugPrint('Skills  By Cat response $response');
      return SkillsByCatModel.fromJson(response);
    } catch (e, stackTrace) {
      debugPrint('skill cat exception  $e ');

      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');

      return null;
    }
  }
}
