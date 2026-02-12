

import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';
import 'model/video_list_model.dart';

class VideoListService {
  static Future<VideoListModel?> fetchVideo({required BuildContext context})async {
    try {
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.videoList;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response = await api.get(url, context, headers: headers);
      return VideoListModel.fromJson(response);
    } catch (e) {
      debugPrint('error in job Count api $e');
      return null;
    }
  }
}