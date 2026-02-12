import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/login/autologin_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/share_preference.dart';
import 'package:zomocook_user/utils/space.dart';

import '../utils/terminate_mode_navigation.dart';

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});

  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage> with TickerProviderStateMixin {
  late AnimationController scaleController;
  late Animation<double> scaleAnimation;

  late AnimationController pumpController;
  late Animation<double> pumpAnimation;

  @override
  void initState() {
    super.initState();

    // First: small → normal with 2 pump bounce
    pumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3000),
    );

    pumpAnimation = TweenSequence([
      TweenSequenceItem(
        tween: Tween(
          begin: 0.2,
          end: 1.1,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 50,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 1.1,
          end: 0.95,
        ).chain(CurveTween(curve: Curves.easeInOut)),
        weight: 25,
      ),
      TweenSequenceItem(
        tween: Tween(
          begin: 0.95,
          end: 1.0,
        ).chain(CurveTween(curve: Curves.easeOutBack)),
        weight: 25,
      ),
    ]).animate(pumpController);

    // Second: sudden large zoom + blue wave
    scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    scaleAnimation = Tween(
      begin: 1.0,
      end: 18.0,
    ).chain(CurveTween(curve: Curves.fastOutSlowIn)).animate(scaleController);

    pumpController.forward();

    pumpController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        Future.delayed(const Duration(milliseconds: 200), () async {
          scaleController.forward();
        });
      }
    });

    scaleController.addStatusListener((status) async {
      if (status == AnimationStatus.completed) {
        await Future.delayed(const Duration(milliseconds: 50));
        if (!mounted) return;
        await _init();
      }
    });

  }

  @override
  void dispose() {
    pumpController.dispose();
    scaleController.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    print('autologin hit');
    final autoLoginCubit = context.read<AutologinCubit>();

    final response = await autoLoginCubit.autoLogin(context) ;

    if (!mounted) return;
    if (response != null && response['status'] == true) {

      if (pendingNotificationData != null) {
        final data = pendingNotificationData!;
        handleNotificationTap(data);
        pendingNotificationData = null;
        return;
      }
      final candidate = response['candidate'];
      final profileStatus = candidate['profile_status'] ?? 'N/A';
      final kycStatus = candidate['kyc_status'];
      final String name = (candidate['name'] ?? '').toString().trim();
      final String stateId = (candidate['state_id'] ?? '').toString().trim();
      final String candidateId = (candidate['id'] ?? '').toString().trim();
      final String token = response['token'].toString().trim();
      SharePreference.setToken = token;
      SharePreference.setCandidateId = candidateId;
      SharePreference.setStateId = stateId;

      if (name.isEmpty) {
        context.pushReplacement(RouteName.completeInfo, extra: false);
      } else if (profileStatus == 'Active' && kycStatus == 'Complete') {
        context.pushReplacement(RouteName.dashboard);
      } else if (profileStatus == 'Active' && kycStatus == 'Pending') {
        context.pushReplacement(RouteName.underReviewDocs,extra: { "message":kycStatus});
        // context.pushReplacement(RouteName.completeInfo);
      } else {
        context.pushReplacement(RouteName.onBoard);
      }
    } else {
      context.pushReplacement(RouteName.onBoard);
    }
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Colors.white,
      body: AnimatedBuilder(
        animation: Listenable.merge([pumpController, scaleController]),
        builder: (context, child) {
          return Stack(
            alignment: Alignment.center,
            children: [
              Transform.scale(
                scale: scaleAnimation.value,
                child: Container(
                  width: scaleAnimation.value > 1 ? 80 : 0,
                  height: scaleAnimation.value > 1 ? 80 : 0,
                  decoration: BoxDecoration(
                    color: AppColor.appBlueClr,
                    shape: BoxShape.circle,
                  ),
                ),
              ),

              // Logo
              Center(
                child: Transform.scale(
                  scale: pumpController.isCompleted
                      ? scaleAnimation.value
                      : pumpAnimation.value,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,border: Border.all(color: AppColor.appRedClr,width: 3)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(4.0),
                          child: Container(
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,border: Border.all(color: AppColor.appBlueClr,width: 2.5)
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(15.0),
                              child: Image.asset(
                                AppImages.logo,
                                height: height * 0.2,
                                width: width * 0.5,
                              ),
                            ),
                          ),
                        ),
                      ),
                      GapV(0.01),
                      SixteenText(txt: 'India’s No.1 Hospitality Jobs App',weight: FontWeight.w700,align: TextAlign.center,),
                     SizedBox(height: 3,),
                      FourteenText(txt: 'Hotels | Restaurant | Home',weight: FontWeight.w500,align: TextAlign.center,),

                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
