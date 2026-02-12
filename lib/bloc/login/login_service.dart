
import 'package:flutter/material.dart';
import 'package:zomocook_user/service/dio_service.dart';
import 'package:zomocook_user/utils/api_endpoints.dart';

import '../../utils/helper.dart';

class LoginService {
  static Future<dynamic> login({
    required BuildContext context,
    required String phoneNo,
    required String deviceId,
    required String fcmToken,
    String deviceType = "Android",
  }) async {
    final deviceId = await Helper.getDeviceId();
    ApiServiceDio api = ApiServiceDio();
    final url = ApiEndpoints.baseUrl+ApiEndpoints.login;
    final body = {
      "phone_no": phoneNo,
      "device_id": deviceId,
      "fcm_token": fcmToken,
      "device_type": deviceType,
    };

    return await api.post(url, context,body: body);
  }

  //Auto Login....

  static Future<dynamic> autologin({
    required BuildContext context,



  }) async {
    try{
      final deviceId = await Helper.getDeviceId();
      final fcmToken = await Helper.getFirebaseToken();
      ApiServiceDio api = ApiServiceDio();
      final url = ApiEndpoints.baseUrl+ApiEndpoints.autoLogin;
      final body = {

        "device_id": deviceId,
        "fcm_token": fcmToken,

      };

      return await api.post(url,context,body: body,);
    }catch (e, stackTrace) {
      print('LoginService.autologin exception: $e \n$stackTrace');
      return null;
    }

  }

  //Match otp.....

  static Future<dynamic> matchOtp({
    required BuildContext context,
    required String phoneNo,
    required String otp,

    required String token,
  }) async {
    ApiServiceDio api = ApiServiceDio();
    final deviceId = await Helper.getDeviceId();
    final fcmToken = await Helper.getFirebaseToken();
    final url = ApiEndpoints.baseUrl + ApiEndpoints.matchOtp;
    final body = {
      "phone_no": phoneNo,
      "otp": otp,
      "device_id": deviceId,
      "fcm_token": fcmToken,
    };

    final headers = {
      "Authorization": "Bearer $token",
    };

    /// 🔹 PRINTS
    print('MATCH OTP URL: $url');
    print('MATCH OTP BODY: $body');
    print('MATCH OTP HEADERS: $headers');

    return await api.post(
      url,
      context,
      body: body,
      headers: headers,
    );
  }


}

