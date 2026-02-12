import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/custom_otp_text_field.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/data/otp/otp_bloc.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/share_preference.dart';
import 'package:zomocook_user/utils/space.dart';

import '../bloc/login/autologin_cubit.dart';
import '../bloc/login/login_cubit.dart';
import '../bloc/login/match_otp_cubit.dart';
import '../bloc/login/match_otp_states.dart';
import '../utils/helper.dart';

class OtpPage extends StatelessWidget {
  OtpPage({super.key, required this.loginData});
  final Map<String, dynamic> loginData;

  @override
  Widget build(BuildContext context) {
    final loginCubit = context.read<LoginCubit>();
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColor.appBlueClr,
      appBar: MyAppBar(txt: ''),
      body: BlocProvider(
        create: (_) => OtpBloc(),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: EighteenText(
                      txt: 'OTP Verification',
                      clr: AppColor.white,
                      weight: FontWeight.w700,
                      align: TextAlign.center,
                    ),
                  ),
                  GapH(0.02),
                  Image.asset(
                    AppImages.otp,
                    height: height * 0.14,
                    width: width * 0.3,
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                margin: EdgeInsets.only(top: height * 0.03),
                padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(getResponsiveFontSize(context, 0.015)),
                    topRight: Radius.circular(getResponsiveFontSize(context, 0.015)),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: height * 0.04),
                    SixteenText(
                      align: TextAlign.center,
                      txt:
                          'We’ve sent a 4-digit code to your mobile number. Enter the code below to continue.',
                    ),
                    SizedBox(height: height * 0.01),
                    Align(
                      alignment: Alignment.center,
                      child: SixteenText(
                        txt: '+91-${loginData['phone_no']}',
                        weight: FontWeight.w700,
                      ),
                    ),

                    SizedBox(height: height * 0.04),

                    OtpTextField(
                      onCompleted: (value) {
                        loginCubit.otp = value;
                      },
                    ),
                    SizedBox(height: height * 0.05),
                    BlocConsumer<MatchOtpCubit, MatchOtpState>(
                      builder: (context, state) {
                        final bool isLoading = state is MatchOtpLoadingState;
                        return MyButton(
                          name: isLoading ? 'Verifying OTP....' : 'Verify OTP',
                          click: () async {
                            context.read<MatchOtpCubit>().matchOtpApi(
                              context: context,
                              phoneNo: loginData['phone_no'],
                              otp: loginCubit.otp.toString(),
                              token: loginCubit.bearerToken,
                            );
                          },
                        );
                      },
                      listener: (BuildContext context, state) {
                        if (state is MatchOtpSuccessState) {
                          final response = state.matchOtpResponse;
                         Fluttertoast.showToast(msg:response['message']);
                          final candidate = response['candidate'];
                          // final profileStatus = candidate['profile_status'] ?? 'N/A';
                          // final kycStatus = candidate['kyc_status'];
                          // final String name = (candidate['name'] ?? '').toString().trim();
                          final String stateId = (candidate['state_id'] ?? '').toString().trim();
                          final String candidateId = (candidate['id'] ?? '').toString().trim();

                          SharePreference.setCandidateId = candidateId;
                          SharePreference.setStateId = stateId;
                          if (response['candidate']['name'] == "" || response['candidate']['name'] == null) {
                            context.push(
                              RouteName.completeInfo,
                              extra: {
                                "isFromLogin": true,
                                "mobile": loginData['phone_no'],
                              },
                            );
                          } else {
                            if (response['candidate']['kyc_status'] ==
                                "Pending") {
                              context.pushReplacement(
                                RouteName.underReviewDocs,extra: {
                                  "message":response['candidate']['kyc_status']
                              }
                              );
                            } else {

                              context.pushReplacement(RouteName.dashboard);
                            }
                          }
                        }

                        if (state is MatchOtpErrorState) {
                          final response = state.matchOtpResponse;
                          Helper.showErrorToast(context, response['message']);
                        }
                      },
                    ),

                    SizedBox(height: height * 0.02),

                    BlocBuilder<OtpBloc, OtpState>(
                      builder: (context, state) {
                        final bloc = context.read<OtpBloc>();
                        final seconds = state.seconds;

                        final isClickable = state is TimerCompletedState;

                        return Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Flexible(
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    color: AppColor.blackColor,
                                    fontSize: getResponsiveFontSize(
                                      context,
                                      0.0115,
                                    ),
                                    fontFamily: 'Lato',
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: "Didn't receive OTP? ",
                                    ),
                                    TextSpan(
                                      text: isClickable
                                          ? "Resend"
                                          : "Resend in $seconds s",
                                      style: TextStyle(
                                        color: isClickable
                                            ? AppColor.appBlueClr
                                            : Colors.grey,
                                        fontWeight: FontWeight.w700,
                                      ),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = isClickable
                                            ? () async {
                                                bloc.add(ResendOtpEvent());
                                                final deviceId =
                                                    await Helper.getDeviceId();
                                                final fcmToken =
                                                    await Helper.getFirebaseToken();
                                                final response = await context
                                                    .read<LoginCubit>()
                                                    .loginApi(
                                                      context: context,
                                                      phoneNo:
                                                          loginData['phone_no'],
                                                      deviceId: deviceId
                                                          .toString(),
                                                      fcmToken: fcmToken
                                                          .toString(),
                                                    );
                                              }
                                            : null,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            Icon(
                              Icons.replay_sharp,
                              color: isClickable
                                  ? AppColor.blackColor
                                  : Colors.grey,
                              size: getResponsiveFontSize(context, 0.017),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
