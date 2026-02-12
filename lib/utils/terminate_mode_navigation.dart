import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';


import '../main.dart';
import '../routes/route_name.dart';


Map<String, dynamic>? pendingNotificationData;
Future<void> tapNotification() async {
  final launchDetails =
  await flutterLocalNotificationsPlugin.getNotificationAppLaunchDetails();

  if (launchDetails?.didNotificationLaunchApp == true &&
      launchDetails!.notificationResponse?.payload != null) {

    pendingNotificationData =
        jsonDecode(launchDetails.notificationResponse!.payload!);
  }
}


  void handleNotificationTap(Map<String, dynamic> data) {
    final navigator = GlobalVariable.globalNavigatorKey.currentState;
    if (navigator == null) {
      debugPrint('❌ Navigator not ready, skipping navigation');
      return;
    }

    final type = data['type'];

    // Post frame callback ensures navigator is ready
    WidgetsBinding.instance.addPostFrameCallback((_) {
      switch (type) {
        case 'job':
        case 'notification':
        case 'notifications':
        // GoRouter use kar rahe ho
          GoRouter.of(navigator.context).go(
            RouteName.notificationPage,
            extra: {'isFromNotification': true},
          );
          break;
        default:
          GoRouter.of(navigator.context).go(
            RouteName.dashboard,
            extra: {'isFromNotification': true},
          );
          break;
      }
    });
  }

