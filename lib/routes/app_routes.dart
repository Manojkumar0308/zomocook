import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/screens/KYC/basic_info.dart';
import 'package:zomocook_user/screens/KYC/complete_info.dart';
import 'package:zomocook_user/screens/KYC/upload_docs.dart';
import 'package:zomocook_user/screens/city/city_screen.dart';
import 'package:zomocook_user/screens/dashboard/browseJob/jobs_details.dart';
import 'package:zomocook_user/screens/dashboard/dashboard.dart';
import 'package:zomocook_user/screens/dashboard/home/demo_reschedule.dart';
import 'package:zomocook_user/screens/dashboard/home/upcoming_demo_schedule.dart';
import 'package:zomocook_user/screens/dashboard/home/view_recent_job_opening.dart';
import 'package:zomocook_user/screens/dashboard/home/view_upcoming_demo_page.dart';
import 'package:zomocook_user/screens/dashboard/profile_page.dart';
import 'package:zomocook_user/screens/login_page.dart';
import 'package:zomocook_user/screens/notification_page.dart';
import 'package:zomocook_user/screens/onboard_screen.dart';
import 'package:zomocook_user/screens/otp_page.dart';
import 'package:zomocook_user/screens/splash_page.dart';
import 'package:zomocook_user/screens/support_page.dart';
import 'package:zomocook_user/screens/under_review_docs.dart';

import '../bloc/job_detail/job_detail_cubit.dart';
import '../bloc/slider/slider_cubit.dart';
import '../main.dart';
import '../screens/camera/camera_screen.dart';
import '../screens/privacy_policy/privacy_policy.dart';
import '../screens/state/state_screen.dart';
import '../screens/terms_n_condition/terms_condition.dart';

class AppRoutes {
  static GoRouter router = GoRouter(
    navigatorKey: GlobalVariable.globalNavigatorKey,
    initialLocation: RouteName.splash
    ,
    routes: [
      animatedGoRoute(
        path: RouteName.splash,
        name: RouteName.splash,
        pageBuilder: (context, state) {
          return SplashPage();
        },
      ),
      animatedGoRoute(
        path: RouteName.loginPage,
        name: RouteName.loginPage,
        pageBuilder: (context, state) {
          return LoginPage();
        },
      ),
      animatedGoRoute(
        path: RouteName.onBoard,
        name: RouteName.onBoard,
        pageBuilder: (context, state) {
          return BlocProvider(

              create: (_) => OnBoardCubit(),
              child: OnBoardScreen());
        },
      ),
      animatedGoRoute(
        path: RouteName.otpPage,
        name: RouteName.otpPage,
        pageBuilder: (context, state) {
          final loginData = state.extra as Map<String, dynamic>?;
          return OtpPage(loginData: loginData ??{});
        },
      ),

      animatedGoRoute(
        path: RouteName.completeProfile,
        name: RouteName.completeProfile,
        pageBuilder: (context, state) {
          final data = state.extra is Map<String, dynamic>
              ? state.extra as Map<String, dynamic>
              : <String, dynamic>{};
          return BasicInfo(data: data);
        },
      ),
      animatedGoRoute(
        path: RouteName.uploadDocs,
        name: RouteName.uploadDocs,
        pageBuilder: (context, state) {
          final userUploadData = state.extra as Map<String, dynamic>?;
          return UploadDocs(userData: userUploadData??{});
        },
      ),
      animatedGoRoute(
        path: RouteName.completeInfo,
        name: RouteName.completeInfo,
        pageBuilder: (context, state) {
          final data = state.extra is Map<String, dynamic>
              ? state.extra as Map<String, dynamic>
              : <String, dynamic>{};
          return CompleteInfo(data: data,);
        },
      ),
      animatedGoRoute(
        path: RouteName.profilePage,
        name: RouteName.profilePage,
        pageBuilder: (context, state) {
          // final userUploadData = state.extra as Map<String, dynamic>;
          return ProfilePage();
        },
      ),
      animatedGoRoute(
        path: RouteName.underReviewDocs,
        name: RouteName.underReviewDocs,
        pageBuilder: (context, state) {
          final data = state.extra as Map<String, dynamic>?;

          final String msg = data?['message'] ?? '';

          return UnderReviewDocs(message: msg);
        },
      ),
      animatedGoRoute(
        path: RouteName.dashboard,
        name: RouteName.dashboard,
        pageBuilder: (context, state) {
          return Dashboard();
        },
      ),
      animatedGoRoute(
        path: RouteName.supportPage,
        name: RouteName.supportPage,
        pageBuilder: (context, state) {
          return SupportPage();
        },
      ),
      animatedGoRoute(
        path: RouteName.notificationPage,
        name: RouteName.notificationPage,
        pageBuilder: (context, state) {
          final extra = state.extra as Map<String, dynamic>;

          final bool isFromNotification =
              extra['isFromNotification'] ?? false;

          return NotificationPage(isFromNotification: isFromNotification,);
        },
      ),
      animatedGoRoute(
        path: RouteName.viewUpcomingDemoPage,
        name: RouteName.viewUpcomingDemoPage,
        pageBuilder: (context, state) {
          return ViewUpcomingDemoPage();
        },
      ),
      animatedGoRoute(
        path: RouteName.termCon,
        name: RouteName.termCon,
        pageBuilder: (context, state) {
          return TermsCondition();
        },
      ),
      animatedGoRoute(
        path: RouteName.viewRecentJobOpening,
        name: RouteName.viewRecentJobOpening,
        pageBuilder: (context, state) {
          return ViewRecentJobOpening();
        },
      ),
      animatedGoRoute(
        path: RouteName.upcomingDemoSchedule,
        name: RouteName.upcomingDemoSchedule,
        pageBuilder: (context, state) {
          final demoId = state.extra as String?;
          return UpcomingDemoSchedule(demoId: demoId??'N/A');
        },
      ),
      animatedGoRoute(
        path: RouteName.demoReschedule,
        name: RouteName.demoReschedule,
        pageBuilder: (context, state) {
          final demoData = state.extra as Map<String,dynamic>?;
          return DemoReschedule(demoData: demoData??{},);
        },
      ),
      animatedGoRoute(
        path: RouteName.jobsDetails,
        name: RouteName.jobsDetails,
        pageBuilder: (context, state) {
          final jobData = state.extra as Map<String, dynamic>?;
          return JobsDetails(jobData: jobData ??{} );
        },
      ),
      animatedGoRoute(
        path: RouteName.cameraView,
        name: RouteName.cameraView,
        pageBuilder: (context, state) {
          final cameras = state.extra as List<CameraDescription>? ?? [];
          return CameraScreen(cameras: cameras);
        },
      ),

      animatedGoRoute(
        path: RouteName.stateScreen,
        name: RouteName.stateScreen,
        pageBuilder: (context, state) {
          return SelectStateScreen();
        },
      ),
      animatedGoRoute(
        path: RouteName.cityScreen,
        name: RouteName.cityScreen,
        pageBuilder: (context, state) {
          return CityScreen();
        },
      ),
      animatedGoRoute(
        path: RouteName.privacyPolicy,
        name: RouteName.privacyPolicy,
        pageBuilder: (context, state) {
          return PrivacyPolicyView();
        },
      ),
    ],
  );
}

GoRoute animatedGoRoute({
  required String path,
  required String name,
  ExitCallback? onExitPage,
  required Widget Function(BuildContext, GoRouterState) pageBuilder,
}) {
  return GoRoute(
    path: path,
    name: name,
    onExit: onExitPage,
    pageBuilder: (context, state) => CustomTransitionPage<void>(
      key: state.pageKey,
      transitionDuration: const Duration(milliseconds: 500),
      child: pageBuilder(context, state),
      transitionsBuilder: (_, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: animation.drive(
            Tween(
              begin: const Offset(1.0, 0),
              end: Offset.zero,
            ).chain(CurveTween(curve: Curves.easeInOut)),
          ),
          child: FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween(
                begin: 0.95,
                end: 1.0,
              ).chain(CurveTween(curve: Curves.easeInOut)).animate(animation),
              child: child,
            ),
          ),
        );
      },
    ),
  );
}

class CustomSlideTransition extends CustomTransitionPage<void> {
  CustomSlideTransition({super.key, required super.child})
    : super(
        transitionDuration: const Duration(milliseconds: 250),
        transitionsBuilder: (_, animation, _, child) {
          return SlideTransition(
            position: animation.drive(
              Tween(
                begin: const Offset(1.5, 0),
                end: Offset.zero,
              ).chain(CurveTween(curve: Curves.bounceIn)),
            ),
            child: child,
          );
        },
      );
}
