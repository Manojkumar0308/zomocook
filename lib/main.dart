import 'dart:convert';
import 'dart:io';

import 'package:camera/camera.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:go_router/go_router.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:zomocook_user/bloc/apply_job/apply_job_cubit.dart';
import 'package:zomocook_user/bloc/candidate/candidate_cubit.dart';
import 'package:zomocook_user/bloc/city_list/city_cubit.dart';
import 'package:zomocook_user/bloc/complete_profile/complete_profile_cubit.dart';
import 'package:zomocook_user/bloc/demo-list/demo_list_cubit.dart';
import 'package:zomocook_user/bloc/education_form/education_cubit.dart';
import 'package:zomocook_user/bloc/hired_candidate/hired_candidate_cubit.dart';
import 'package:zomocook_user/bloc/job_category/job_cat_cubit.dart';
import 'package:zomocook_user/bloc/job_detail/job_detail_cubit.dart';
import 'package:zomocook_user/bloc/job_type/job_type_cubit.dart';
import 'package:zomocook_user/bloc/login/autologin_cubit.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';
import 'package:zomocook_user/bloc/login/match_otp_cubit.dart';
import 'package:zomocook_user/bloc/logout/logout_cubit.dart';
import 'package:zomocook_user/bloc/notifications/notification_cubit.dart';
import 'package:zomocook_user/bloc/state_list/state_cubit.dart';
import 'package:zomocook_user/bloc/tabs_bloc/cubit/basic_cubit.dart';
import 'package:zomocook_user/bloc/text_update_cubit/text_update_cubit.dart';
import 'package:zomocook_user/bloc/upload_document/upload_doc_cubit.dart';
import 'package:zomocook_user/data/dashboardCubit/dashboard_cubit.dart';
import 'package:zomocook_user/data/helper/helper_cubit.dart';
import 'package:zomocook_user/data/rescheduleDemo/reschedule_demo_cubit_bloc.dart';
import 'package:zomocook_user/routes/app_routes.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/share_preference.dart';

import 'bloc/career_highlight/career_highLightCubit.dart';
import 'bloc/choose_me/choose_me_cubit.dart';
import 'bloc/cooking_skills/cooking_skill_cubit.dart';
import 'bloc/delete_account/del_account_cubit.dart';
import 'bloc/demo_detail/demo_detail_cubit.dart';
import 'bloc/errors/error_cubit.dart';
import 'bloc/exp_range/exp_range_cubit.dart';
import 'bloc/file_upload/file_upload_cubit.dart';
import 'bloc/job_applic_status/job_application_cubit.dart';
import 'bloc/job_count/job_count_cubit.dart';
import 'bloc/job_list/job_list_cubit.dart';
import 'bloc/job_position/job_position_cubit.dart';
import 'bloc/job_pref_load/job_pref_cubit.dart';
import 'bloc/load_career/load_career_cubit.dart';
import 'bloc/load_document/load_document_cubit.dart';
import 'bloc/load_skill/load_skill_cubit.dart';
import 'bloc/load_work_exp/load_work_exp_cubit.dart';
import 'bloc/multi_image/multi_image_cubit.dart';
import 'bloc/my_application/my_application_cubit.dart';
import 'bloc/pdf_file_cubit/pdf_file_cubit.dart';
import 'bloc/photo_gallery/photo_gallery_cubit.dart';
import 'bloc/privacy-policy/privacy_policy_cubit.dart';
import 'bloc/profile_pic/profile_pic_cubit.dart';
import 'bloc/remove_job/remove_job_cubit.dart';
import 'bloc/reschedule/reschedule_cubit.dart';
import 'bloc/reschedule_date_time/reschedule_date_time_cubit.dart';
import 'bloc/salary_range/salary_range_cubit.dart';
import 'bloc/save_career_highlight/save_career_cubit.dart';
import 'bloc/save_job/save_job_cubit.dart';
import 'bloc/save_job_pref/save_job_cubit.dart';
import 'bloc/save_skill/save_skill_cubit.dart';
import 'bloc/save_work_exp/save_work_exp_cubit.dart';
import 'bloc/slider/slider_cubit.dart';
import 'bloc/social_media/social_media_cubit.dart';
import 'bloc/tabs_bloc/cubit/save_basic_cubit.dart';
import 'bloc/video_list/video_list_cubit.dart';
import 'bloc/web_settings/web_setting_cubit.dart';
import 'bloc/work_experience/work_exp_cubit.dart';
import 'routes/route_name.dart';
import 'utils/terminate_mode_navigation.dart';

late final List<CameraDescription> cameras;
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  await SharePreference.init();
  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  cameras = await availableCameras();
  FirebaseMessaging.onMessage.listen(showFlutterNotification);
  FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  await FirebaseMessaging.instance.requestPermission();
  await tapNotification();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();

    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint('📩 FOREGROUND NOTIFICATION RECEIVED');
      print(message.toMap());
      print(message.notification?.toMap());
      debugPrint('➡️ messageId: ${message.messageId}');
      debugPrint('➡️ from: ${message.from}');
      debugPrint('➡️ data: ${message.data}');
      debugPrint('➡️ notification: ${message.notification}');
      debugPrint('➡️ title: ${message.notification?.title}');
      debugPrint('➡️ body: ${message.notification?.body}');

      showFlutterNotification(message);
    });

    // Background state
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('BACKGROUND notification tapped');
      print(message.data);

      handleNotificationNavigation(message.data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => RescheduleDemoCubitBloc()),

          BlocProvider(create: (context) => DashboardCubit()),
          BlocProvider(create: (context) => HelperCubit()),
          BlocProvider(create: (context) => LoginCubit()),
          BlocProvider(create: (context) => MatchOtpCubit()),
          BlocProvider(create: (context) => AutologinCubit()),
          BlocProvider(create: (_) => ProfilePicCubit()),
          BlocProvider(create: (_) => GenderCubit()),
          BlocProvider(create: (_) => CategoryCubit()),
          BlocProvider<IdFileCubit>(create: (_) => IdFileCubit()),
          BlocProvider<AcademicFileCubit>(create: (_) => AcademicFileCubit()),
          BlocProvider<ExperienceFileCubit>(
            create: (_) => ExperienceFileCubit(),
          ),
          BlocProvider<ResumeFileCubit>(create: (_) => ResumeFileCubit()),
          BlocProvider(create: (_) => JobCatCubit()),
          BlocProvider(create: (_) => JobTypeCubit()),
          BlocProvider(create: (_) => StateListCubit()),
          BlocProvider(create: (_) => SelectedStateCubit()),
          BlocProvider(create: (_) => CityListCubit()),
          BlocProvider(create: (_) => SelectedCityCubit()),
          BlocProvider(create: (_) => SelectedJobTypeCubit()),
          BlocProvider(create: (_) => SelectedJobCategoryCubit()),
          BlocProvider(create: (_) => LogoutCubit()),
          BlocProvider(create: (_) => CompleteProfileCubit()),
          BlocProvider(create: (_) => NotificationCubit()),
          BlocProvider(create: (_) => CandidateCubit()),
          BlocProvider(create: (_) => WebSettingCubit()),
          BlocProvider(create: (_) => PrivacyPolicyCubit()),
          BlocProvider(create: (_) => RescheduleDateTimeCubit()),
          BlocProvider(create: (_) => JobListCubit()),
          BlocProvider(create: (_) => JobDetailCubit()),
          BlocProvider(create: (_) => DemoListCubit()),
          BlocProvider(create: (_) => DemoDetailCubit()),
          BlocProvider(create: (_) => ErrorCubit()),
          BlocProvider(create: (_) => RescheduleCubit()),
          BlocProvider(create: (_) => MyApplicationCubit()),
          BlocProvider(create: (_) => SelectedJobPositionCubit()),
          BlocProvider(create: (_) => SelectExperienceRangeCubit()),
          BlocProvider(create: (_) => SelectSalaryRangeCubit()),
          BlocProvider(create: (_) => JobPositionCubit()),
          BlocProvider(create: (_) => ExperienceRangeCubit()),
          BlocProvider(create: (_) => SalaryRangeCubit()),
          BlocProvider(create: (_) => ApplyJobCubit()),
          BlocProvider(create: (_) => SliderCubit()),
          BlocProvider(create: (_) => JobCountCubit()),
          BlocProvider(create: (_) => VideoListCubit()),
          BlocProvider(create: (_) => LanguageCubit()),
          BlocProvider(create: (_) => BoolCubit()),
          BlocProvider(create: (_) => MaritalStatusCubit()),
          BlocProvider(create: (_) => SkillCategoryCubit()),
          BlocProvider(create: (_) => SkillSectionCubit()),
          BlocProvider(create: (_) => CareerHighLightCubit()),
          BlocProvider(create: (_) => ChooseMeCubit()),
          BlocProvider(create: (_) => WorkExperienceCubit()),
          BlocProvider(create: (_) => EducationCubit()),
          BlocProvider(create: (_) => TabIndexCubit()),
          BlocProvider(create: (_) => SocialMediaCubit()),
          BlocProvider(create: (_) => MultiImageCubit()),
          BlocProvider(create: (_) => BasicCubit()),
          BlocProvider(create: (_) => SaveBasicCubit()),
          BlocProvider(create: (_) => JobTypeMultiCubit()),
          BlocProvider(create: (_) => JobCategoryMultiCubit()),
          BlocProvider(create: (_) => JobPositionCubit()),
          BlocProvider(create: (_) => JobPosMultiCubit()),
          BlocProvider(create: (_) => CityMultiCubit()),
          BlocProvider(create: (_) => SaveJobCubit()),
          BlocProvider(create: (_) => CookingSkillCubit()),
          BlocProvider(create: (_) => JobPrefCubit()),
          BlocProvider(create: (_) => SkillByCatCubit()),
          BlocProvider(create: (_) => SkillCatMultiCubit()),
          BlocProvider(create: (_) => CookingPrefMultiCubit()),
          BlocProvider(create: (_) => SaveSkillCubit()),
          BlocProvider(create: (_) => LoadSkillCubit()),
          BlocProvider(create: (_) => SaveWorkExpCubit()),
          BlocProvider(create: (_) => WorkLoadExpCubit()),
          BlocProvider(create: (_) => SaveCareerCubit()),
          BlocProvider(create: (_) => LoadCareerCubit()),
          BlocProvider(create: (_) => UploadDocCubit()),
          BlocProvider(create: (_) => LoadDocumentCubit()),
          BlocProvider(create: (_) => SocialMediaUploadCubit()),
          BlocProvider(create: (_) => PhotoGalleryUploadCubit()),
          BlocProvider(create: (_) => LoadGalleryCubit()),
          BlocProvider(create: (_) => SaveJobCubits()),
          BlocProvider(create: (_) => RemoveJobCubit()),
          BlocProvider(create: (_) => DelAccountCubit()),
          BlocProvider(create: (_) => DeleteAccCubit()),
          BlocProvider(create: (_) => HiredCandidateCubit()),
          BlocProvider(create: (_) => JobApplicationStatusCubit()),
        ],
        child: MaterialApp.router(
          routerConfig: AppRoutes.router,

          title: 'ZOMOCOOK',
          theme: ThemeData(
            fontFamily: 'Lato',
            brightness: Brightness.light,
            scaffoldBackgroundColor: AppColor.bgColor,
          ),
          debugShowCheckedModeBanner: false,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(1)),
              child: child!,
            );
          },
        ),
      ),
    );
  }
}

final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
    FlutterLocalNotificationsPlugin();

@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  print('message recieved ${message}');
  await Firebase.initializeApp();
  await setupFlutterNotifications();
  await showFlutterNotification(message);
}

Future<void> setupFlutterNotifications() async {
  const androidSettings = AndroidInitializationSettings('@mipmap/ic_launcher');

  final iosSettings = DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
  );

  final settings = InitializationSettings(
    android: androidSettings,
    iOS: iosSettings,
  );

  await flutterLocalNotificationsPlugin.initialize(
    settings,
    onDidReceiveNotificationResponse: (NotificationResponse response) {
      if (response.payload == null) return;
      print('Manoj notification $response');

      if (response.payload == null) return;

      final Map<String, dynamic> data = jsonDecode(response.payload!);

      handleNotificationNavigation(data);
    },
  );

  await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

Future<void> showFlutterNotification(RemoteMessage message) async {
  String title =
      message.data['title'] ?? message.notification?.title ?? 'Notification';

  String body =
      message.data['body'] ?? message.notification?.body ?? 'New Notification';

  // Get image from multiple possible keys or use default
  String image =
      message.data['image'] ??
      message.data['image_url'] ??
      message.data['picture'] ??
      message.data['icon'] ??
      ''; // Empty if no image

  print('🔍 Final Title: $title, Body: $body');
  print('🖼️ Image from data: $image');

  // If no image in data, check notification
  if (image.isEmpty) {
    image =
        message.notification?.android?.imageUrl ??
        message.notification?.apple?.imageUrl ??
        '';
  }

  // If still no image, use your app's default logo
  if (image.isEmpty) {
    // Use your app's default image from assets or network
    image = 'https://yourdomain.com/app_logo.png'; // Replace with your logo URL
    print('⚠️ No image in notification, using default');
  }

  // Check if body is URL (for special cases)
  final bool bodyStartsWithUrl =
      body.trim().toLowerCase().startsWith('http://') ||
      body.trim().toLowerCase().startsWith('https://');

  if (bodyStartsWithUrl) {
    body = 'image';
    print(' Body starts with URL, replaced with "image"');
  }

  const String channelId = 'zoom_cook_channel';
  const String channelName = 'Notifications';

  // Create notification channel with high importance
  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    channelId,
    channelName,
    description: 'ZomoCook App Notifications',
    importance: Importance.high,

    playSound: true,
    sound: RawResourceAndroidNotificationSound('notification'),
    enableVibration: true,
    enableLights: true,
    ledColor: Colors.blue,
    showBadge: true,
  );

  // Create or update channel
  await flutterLocalNotificationsPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);

  String? imagePath;

  // Always try to download image (even if it's default)
  if (image.isNotEmpty) {
    try {
      imagePath = await _downloadImage(image);
      print('Notification image downloaded: $imagePath');
    } catch (e) {
      print('Error downloading notification image: $e');
      // If download fails, don't use image
      imagePath = null;
    }
  }

  AndroidNotificationDetails androidDetails;

  if (imagePath != null) {
    // With image - use BigPictureStyle
    androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      enableLights: true,
      color: Colors.blue,
      largeIcon: FilePathAndroidBitmap(imagePath),
      styleInformation: BigPictureStyleInformation(
        FilePathAndroidBitmap(imagePath),
        largeIcon: FilePathAndroidBitmap(imagePath),
        contentTitle: title,
        summaryText: body,
        htmlFormatContentTitle: true,
        htmlFormatSummaryText: true,
      ),
      icon: '@mipmap/ic_launcher',
      showWhen: true,
      autoCancel: true,
    );
  } else {
    // Without image - use BigTextStyle
    androidDetails = AndroidNotificationDetails(
      channel.id,
      channel.name,
      channelDescription: channel.description,
      importance: Importance.high,
      priority: Priority.high,
      playSound: true,
      enableVibration: true,
      enableLights: true,
      color: Colors.blue,
      styleInformation: BigTextStyleInformation(
        body,
        contentTitle: title,
        htmlFormatContentTitle: true,
        htmlFormatBigText: true,
      ),
      icon: '@mipmap/ic_launcher',
      showWhen: true,
      autoCancel: true,
    );
  }

  final iosDetails = DarwinNotificationDetails(
    presentAlert: true,
    presentBadge: true,
    presentSound: true,
    attachments: imagePath != null
        ? [DarwinNotificationAttachment(imagePath)]
        : const [],
  );

  final notificationDetails = NotificationDetails(
    android: androidDetails,
    iOS: iosDetails,
  );

  print('📱 Showing notification - Title: $title, Body: $body');

  try {
    await flutterLocalNotificationsPlugin.show(
      DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title,
      body,
      notificationDetails,
      payload: jsonEncode(message.data),
    );
    print('✅ Notification displayed successfully');
  } catch (e) {
    print('❌ Error displaying notification: $e');
  }
}

Future<String?> _downloadImage(String url) async {
  try {
    print('Downloading notification image from: $url');
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final directory = await getTemporaryDirectory();
      final filename =
          'notification_${DateTime.now().millisecondsSinceEpoch}.jpg';
      final filePath = '${directory.path}/$filename';

      final File imageFile = File(filePath);
      await imageFile.writeAsBytes(response.bodyBytes);

      print('✅ Image downloaded successfully: $filePath');
      return filePath;
    } else {
      print('❌ Failed to download image. Status code: ${response.statusCode}');
    }
  } catch (e) {
    print('❌ Error downloading image: $e');
  }
  return null;
}

void handleNotificationNavigation(Map<String, dynamic> data) {
  final context = GlobalVariable.globalNavigatorKey.currentContext;
  if (context == null) {
    debugPrint('❌ Context null, navigation skipped');
    return;
  }

  final type = data['type'];

  debugPrint('➡️ Navigating for type: $type');

  Future.delayed(const Duration(milliseconds: 300), () {
    switch (type) {
      case 'job':
        context.pushReplacement(
          RouteName.notificationPage,
          extra: {'isFromNotification': true},
        );
        break;
      case 'notification':
        context.pushReplacement(
          RouteName.notificationPage,
          extra: {'isFromNotification': true},
        );
        break;
      case 'notifications':
        context.pushReplacement(
          RouteName.notificationPage,
          extra: {'isFromNotification': true},
        );
        break;
      default:
        context.pushReplacement(
          RouteName.dashboard,
          extra: {'isFromNotification': true},
        );
        break;
    }
  });
}

class GlobalVariable {
  /// App level scaffold key (navigation ke liye)
  static final GlobalKey<NavigatorState> globalNavigatorKey =
      GlobalKey<NavigatorState>();

  static final GlobalKey<ScaffoldMessengerState> globalScaffoldKey =
      GlobalKey<ScaffoldMessengerState>();
}
