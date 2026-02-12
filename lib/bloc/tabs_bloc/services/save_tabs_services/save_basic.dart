import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import '../../../../service/dio_service.dart';
import '../../../../utils/api_endpoints.dart';
import '../../../complete_profile/complete_profile_cubit.dart';
import '../../../login/login_cubit.dart';

class SaveBasic {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl, // e.g. https://example.com/
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  static Future<CommonResponseModel?> saveBasic({
    required BuildContext context,
    required String tab,
    required String name,
    required String email_id,
    required String phone_no,
    required String alt_phone_no,
    required String age,
    required String dob,
    required String gender,
    required String marital_status,
    required String state_id,
    required String city_id,
    required String address,
    required String languages,
    required File? profileImage,

  }) async {
    try{
      // final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;
      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;


      final formData = FormData.fromMap({
        "id":userId.toString(),
        "tab":tab,
        "name":name,
        "email_id":email_id,
        "phone_no":phone_no,
        "alt_phone_no":alt_phone_no,
        "age":age,
        "dob":dob,
        "gender":gender,
        "marital_status":marital_status,
        "state_id":state_id,
        "city_id":city_id,
        "address":address,
        "languages":languages,
        if (profileImage != null)
          "profile_image": await MultipartFile.fromFile(
            profileImage.path,
            filename: profileImage.path.split('/').last,
          ),
      });
      final  response = await _dio.post(
        ApiEndpoints.saveForm,
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
          contentType: 'multipart/form-data',
        ),
      );
      debugPrint("API RESPONSE: ${response.data}");

      return CommonResponseModel.fromJson(response.data);
    }on DioException catch (e) {
      debugPrint("API ERROR: ${e.response?.data}");
return CommonResponseModel(status: false, message: e.response?.data['message']);
    }

    catch(e,stackTrace){
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      return CommonResponseModel(status: false, message: e.toString());
    }
  }
}
