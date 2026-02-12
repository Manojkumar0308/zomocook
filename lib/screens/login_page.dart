import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/login/login_state.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/components/my_field.dart';
import 'package:zomocook_user/data/helper/helper_cubit.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/share_preference.dart';
import 'package:zomocook_user/utils/space.dart';

import '../bloc/login/login_cubit.dart';
import '../utils/helper.dart';

class LoginPage extends StatelessWidget {
  LoginPage({super.key});

  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: AppColor.appBlueClr,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              left: width * 0.02,
              right: width * 0.02,
              top: height * 0.10,

              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,

                children: [
                  Container(
                    padding: EdgeInsets.all(getResponsiveFontSize(context, 0.015)),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColor.white,
                    ),
                    child: Image.asset(AppImages.logo, height: height * 0.15),
                  ),
                  GapV(0.02),
                  SixteenText(
                    txt: 'Connect With Top Restaurants',
                    clr: AppColor.white,
                    weight: FontWeight.w700,
                    align: TextAlign.center,
                  ),
                ],
              ),
            ),

            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: hrScreenPad(context),
                  vertical: height * 0.05,
                ),
                decoration: BoxDecoration(
                  color: AppColor.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(getResponsiveFontSize(context, 0.018)),
                    topRight: Radius.circular(getResponsiveFontSize(context, 0.018)),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Align(
                      alignment: Alignment.center,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          TwentyText(txt: 'Welcome', weight: FontWeight.w600),

                          SizedBox(height: height * 0.006),
                          SixteenText(
                            txt: 'Login to Continue Culinary Journey',
                            align: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: height * 0.04),
                    SixteenText(txt: 'Mobile Number'),
                    SizedBox(height: height * 0.005),
                    MyField(
                      controller: _controller,
                      hint: 'Enter Mobile Number',
                      maxLength: 10,
                      keyboardType: TextInputType.number,
                      prefixIcon: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [SixteenText(txt: '+91')],
                      ),
                      onChanged: (value) {
                        if (value.length == 10) {
                          FocusScope.of(context).unfocus();
                        }
                      },
                    ),

                    SizedBox(height: height * 0.05),

                    BlocConsumer<LoginCubit, LoginState>(
                      builder: (context, state) {
                        final bool isLoading = state is LoginLoadingState;
                        return MyButton(
                          name: isLoading ? 'Sending OTP....' : 'Send OTP',
                          click: () async {
                            final deviceId = await Helper.getDeviceId();
                            final fcmToken = await Helper.getFirebaseToken();
                            final response = await context
                                .read<LoginCubit>()
                                .loginApi(
                                  context: context,
                                  phoneNo: _controller.text,
                                  deviceId: deviceId.toString(),
                                  fcmToken: fcmToken.toString(),
                                );
                            final String token = response!['token'].toString().trim();
                            SharePreference.setToken = token;
                            if (response != null &&
                                response['status'] == true) {
                              context.push(
                                RouteName.otpPage,
                                extra: {
                                  "phone_no": _controller.text,
                                  "token": response['token'],
                                },
                              );
                            }
                          },
                        );
                      },
                      listener: (BuildContext context, state) {
                        if (state is LoginSuccessState) {
                          final response = state.loginResponse;
                          // Helper.showSuccessToast(
                          //   context,
                          //   '${response['message']}\n Your OTP is: ${response['otp']}',
                          // );
                        }

                        if (state is LoginErrorState) {
                          final response = state.loginResponse;
                          Helper.showErrorToast(context, response['message']);
                        }
                      },
                    ),
                    SizedBox(height: height * 0.04),
                    Align(
                      alignment: Alignment.center,
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: getResponsiveFontSize(context, 0.0115),
                            color: AppColor.blackColor,
                            fontFamily: 'Lato',
                          ),
                          children: [
                            TextSpan(text: 'By continuing, you agree to our '),
                            TextSpan(
                              text: 'Terms',
                              style: TextStyle(color: AppColor.appBlueClr),
                              // recognizer: TapGestureRecognizer()
                              //   ..onTap = () {
                              //     // context.read<HelperCubit>().launchAppUrl(
                              //     //   'https://zomocook.com/terms-and-conditions/',
                              //     // );
                              //   },
                            ),

                            TextSpan(text: ' & '),
                            TextSpan(
                              text: 'Privacy Policy',
                              style: TextStyle(color: AppColor.appBlueClr),
                              // recognizer: TapGestureRecognizer()
                              //   ..onTap = () {
                              //     // context.read<HelperCubit>().launchAppUrl(
                              //     //   'https://zomocook.com/privacy-policy/',
                              //     // );
                              //   },
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Column(
            //   crossAxisAlignment: .center,
            //   mainAxisAlignment: .center,
            //   children: [
            //     GapV(0.25),
            //     Container(
            //       padding: .all(10),
            //       decoration: BoxDecoration(
            //         shape: BoxShape.circle,
            //         color: AppColor.white,
            //       ),
            //       child: Image.asset(AppImages.logo, height: height * 0.15),
            //     ),
            //     GapV(0.01),
            //     SixteenText(
            //       txt: 'Connect with top restaurants',
            //       clr: AppColor.white,
            //       weight: FontWeight.w600,
            //     ),

            //     SizedBox(height: height * 0.1),

            //     Container(
            //       decoration: BoxDecoration(color: AppColor.white),
            //       child: Column(
            //         children: [
            // Align(
            //   alignment: .center,
            //   child: Column(
            //     mainAxisSize: .min,
            //     children: [
            //       TwentyText(txt: 'Welcome', weight: FontWeight.w600),

            //       SizedBox(height: height * 0.01),
            //       EighteenText(txt: 'Login to continue your journey'),
            //     ],
            //   ),
            // ),
            // SizedBox(height: height * 0.03),
            // SixteenText(txt: 'Mobile Number'),

            // SizedBox(height: height * 0.01),
            // MyField(
            //   controller: _controller,
            //   hint: 'Enter Mobile Number',
            //   maxLength: 10,
            //   keyboardType: TextInputType.number,
            //   prefixIcon: Column(
            //     crossAxisAlignment: .center,
            //     mainAxisAlignment: .center,
            //     children: [SixteenText(txt: '+91')],
            //   ),
            // ),
            //       SizedBox(height: height * 0.05),

            //       MyButton(
            //         name: 'Send OTP',
            //         click: () {
            //           context.push(RouteName.otpPage);
            //         },
            //       ),
            //       SizedBox(height: height * 0.04),
            //       Align(
            //         alignment: .center,
            //         child: RichText(
            //           textAlign: .center,
            //           text: TextSpan(
            //             style: TextStyle(
            //               fontSize: getResponsiveFontSize(context, 0.0115),
            //               color: AppColor.blackColor,
            //               fontFamily: 'Lato',
            //             ),
            //             children: [
            //               TextSpan(
            //                 text: 'By continuing, you agree to our ',
            //               ),
            //               TextSpan(
            //                 text: 'Terms',
            //                 style: TextStyle(color: AppColor.appBlueClr),
            //                 recognizer: TapGestureRecognizer(),
            //               ),
            //               TextSpan(text: ' & '),
            //               TextSpan(
            //                 text: 'Privacy Policy',
            //                 style: TextStyle(color: AppColor.appBlueClr),
            //                 recognizer: TapGestureRecognizer(),
            //               ),
            //             ],
            //           ),
            //         ),
            //       ),
            //     ],
            //   ),
            // ),
            //   ],
            // ),
          ],
        ),
      ),
    );
  }
}
