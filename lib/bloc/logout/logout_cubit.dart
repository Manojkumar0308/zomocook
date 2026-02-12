import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/logout/logout_service.dart';
import 'package:zomocook_user/bloc/logout/logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  LogoutCubit() : super(LogoutInitialState());

  Future<Map<String, dynamic>?> logoutApi(
    BuildContext context,
    String id,
  ) async {
    try {
      emit(LogoutLoadingState());

      final response = await LogoutService.logout(context: context, id: id);

      if (response != null) {
        emit(LogoutSuccessState(logoutResp: response));
      } else {
        emit(LogoutErrorState(logoutRespError: response['message']));
      }
      return response;
    } catch (e) {
      String errorMessage = 'Something went wrong';

      if (e is DioException) {
        if (e.response != null &&
            e.response?.data != null &&
            e.response?.data['message'] != null) {
          errorMessage = e.response!.data['message'];
        } else if (e.message != null) {
          errorMessage = e.message!;
        }
      } else {
        errorMessage = e.toString();
      }

      emit(LogoutExceptionState(logoutResp: errorMessage));

      return {'status': false, 'message': errorMessage};
    }
  }
}
