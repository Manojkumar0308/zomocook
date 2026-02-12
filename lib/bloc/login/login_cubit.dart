import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/login/login_state.dart';

import '../../utils/api_endpoints.dart';
import 'login_service.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit() : super(LoginInitialState());

  String otp = '';
  String bearerToken = '';
  Future<Map<String, dynamic>?> loginApi({
    required BuildContext context,
    required String phoneNo,
    required String deviceId,
    required String fcmToken,
    String deviceType = "Android",
  }) async {
    emit(LoginLoadingState());

    try {
      final response = await LoginService.login(
        context: context,
        phoneNo: phoneNo,
        deviceId: deviceId,
        fcmToken: fcmToken,
      );

      if (response != null) {
        bearerToken = response['token']?.toString() ?? 'N/A';
        emit(LoginSuccessState(response));
      } else {
        emit(LoginErrorState(response));
      }
      return response;
    } catch (e) {
      emit(LoginExceptionState(e.toString()));
      return null;
    }
  }

  void updateBearerToken(String token) {
    bearerToken = token;
    debugPrint('Bearer token updated: $bearerToken');
  }
}
