import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:zomocook_user/bloc/login/autologin_state.dart';

import '../candidate/candidate_cubit.dart';
import '../complete_profile/complete_profile_cubit.dart';
import 'login_cubit.dart';
import 'login_service.dart';

class AutologinCubit extends Cubit<AutoLoginState> {
  AutologinCubit() : super(AutoLoginInitialState());
  String mobile = '';
  Future<Map<String,dynamic>?> autoLogin(BuildContext context) async {
    try {
      emit(AutoLoginLoadingState());
      final response = await LoginService.autologin(context: context);
      if (response != null) {
        if (response['status'] == true) {

          context.read<CandidateCubit>().setCandidate(response['candidate']);
          final String token = response['token'];
          mobile = response['candidate']['phone_no'];
          context.read<LoginCubit>().updateBearerToken(token);
          context.read<CompleteProfileCubit>().updateUserId(
            response['candidate']['id'],
          );

        }

        emit(AutoLoginSuccessState(response));

      } else {
        emit(AutoLoginErrorState(response));
      }
      return response;
    } catch (e,stackTrace) {
      emit(AutoLoginExceptionState(e.toString()));
      print('autologin_cubit $e with stackTrace $stackTrace');
      return null;
    }
  }
}
