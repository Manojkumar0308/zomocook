import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../candidate/candidate_cubit.dart';
import '../complete_profile/complete_profile_cubit.dart';
import 'login_service.dart';
import 'match_otp_states.dart';

class MatchOtpCubit extends Cubit<MatchOtpState> {
  MatchOtpCubit() : super(MatchOtpInitialState());

  Future<Map<String, dynamic>?> matchOtpApi({
    required BuildContext context,
    required String phoneNo,
    required String otp,
    required String token,
  }) async {
    emit(MatchOtpLoadingState());

    try {
      final response = await LoginService.matchOtp(
        context: context,
        phoneNo: phoneNo,
        otp: otp,
        token: token,
      );

      if (response != null) {
        if (response['status'] == true) {
          context.read<CompleteProfileCubit>().updateUserId(
            response['candidate']['id'],
          );
          context.read<CandidateCubit>().setCandidate(response['candidate']);
        }

        emit(MatchOtpSuccessState(response));
      } else {
        emit(MatchOtpErrorState(response));
      }
      return response;
    } catch (e) {
      emit(MatchOtpExceptionState(e.toString()));
      return null;
    }
  }
}
