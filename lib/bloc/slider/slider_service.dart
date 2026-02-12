import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/slider/model/slider_model.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../login/login_cubit.dart';

class SliderService {
  static Future<SliderListModel?> sliderListApi({required BuildContext context})async{
    try{
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl + ApiEndpoints.sliderList;
      final token = context.read<LoginCubit>().bearerToken;
      final headers = {"Authorization": "Bearer $token"};

      final response  = await api.get(url, context, headers: headers);
      return SliderListModel.fromJson(response);
    }catch(e){
      debugPrint('error in slider list api $e');
      return null;
    }

  }
}