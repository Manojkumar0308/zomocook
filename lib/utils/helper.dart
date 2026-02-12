import 'dart:io';

import 'package:camera/camera.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:toastification/toastification.dart';

import '../bloc/profile_pic/profile_pic_cubit.dart';
import '../bloc/text_update_cubit/text_update_cubit.dart';
import '../routes/route_name.dart';
import '../widgets/customText.dart';
import 'app_color.dart';

bool _isToastShowing = false;

class Helper {
  static bool isDobPicked = false;
  static void showSnackBar(BuildContext context, String message, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  static Future<String?> getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id;
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor;
    }
    return null;
  }

  static Future<String?> getFirebaseToken() async {
    try {
      // Request notification permission (iOS)
      await FirebaseMessaging.instance.requestPermission();

      // Get FCM Token
      String? token = await FirebaseMessaging.instance.getToken();

      print("🔥 FCM Token: $token");

      return token;
    } catch (e) {
      print("⚠️ Error getting FCM token: $e");
      return null;
    }
  }

  static void showSuccessToast(BuildContext context, String message) {
    if (_isToastShowing) return;

    _isToastShowing = true;

    toastification.show(
      context: context,

      description: RichText(
        text: TextSpan(
          text: message,
          style: const TextStyle(color: Colors.black),
        ),
      ),
      autoCloseDuration: const Duration(seconds: 3),
      style: ToastificationStyle.minimal,
      type: ToastificationType.success,
      showIcon: true,
      primaryColor: Colors.green,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    );

    // Reset the flag after the toast duration
    Future.delayed(const Duration(seconds: 3), () {
      _isToastShowing = false;
    });
  }

  static void showErrorToast(BuildContext context, String message) {
    if (_isToastShowing) return;

    _isToastShowing = true;

    toastification.show(
      context: context,
      // title: Text(''),
      description: RichText(
        text: TextSpan(
          text: message,
          style: const TextStyle(color: Colors.black),
        ),
      ),
      autoCloseDuration: const Duration(seconds: 3),
      style: ToastificationStyle.minimal,
      type: ToastificationType.error,
      showIcon: true,
      primaryColor: Colors.red,
      backgroundColor: Colors.white,
      foregroundColor: Colors.black,
    );

    Future.delayed(const Duration(seconds: 3), () {
      _isToastShowing = false;
    });
  }

  Future<File?> pickFromGallery() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.gallery);

    if (picked != null) return File(picked.path);
    return null;
  }

  Future<File?> openCameraFlow(BuildContext context) async {
    try {
      // Get available cameras
      final cameras = await availableCameras();

      if (cameras.isEmpty) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("No cameras available")));
        return null;
      }

      // Open CameraScreen via GoRouter and pass all cameras
      final file = await context.push<File?>(
        RouteName.cameraView,
        extra: cameras,
      );

      return file;
    } catch (e) {
      print("Error opening camera: $e");
      return null;
    }
  }

  void showImagePickerDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  text: "Choose Options",
                  fontSize: 18,
                  fontWeight: FontWeight.w500,
                ),
                const SizedBox(height: 10),
                const Divider(),

                // Pick from Gallery
                ListTile(
                  leading: const Icon(Icons.photo),
                  title: CustomText(
                    text: "Pick from Gallery",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () async {
                    final file = await pickFromGallery();
                    if (file != null) {
                      print('Gallery picked image: $file');
                      context.read<ProfilePicCubit>().setImage(file);
                    }
                    context.pop();
                  },
                ),

                const Divider(),

                // Take from Camera
                ListTile(
                  leading: const Icon(Icons.camera_alt),
                  title: CustomText(
                    text: "Take From Camera",
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  onTap: () async {
                    final xfile = await openCameraFlow(context);
                    if (xfile != null) {
                      final file = File(xfile.path);
                      print('Camera picked image: $file');
                      context.read<ProfilePicCubit>().setImage(file);
                    }
                    context.pop();
                  },
                ),

                const Divider(),

                // Remove Image Option (if image exists)
                BlocBuilder<ProfilePicCubit, ProfilePicState>(
                  builder: (context, state) {
                    if (state.imageFile != null) {
                      return ListTile(
                        leading: const Icon(Icons.delete, color: Colors.red),
                        title: CustomText(
                          text: "Remove Image",
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.red,
                        ),
                        onTap: () {
                          context.read<ProfilePicCubit>().removeImage();
                          context.pop();
                          Fluttertoast.showToast(msg: 'Image removed');
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  //Date Picker method
  // Future<void> selectDob(
  //   BuildContext context,
  //   TextEditingController controller,
  // ) async {
  //   DateTime? pickedDate = await showDatePicker(
  //     context: context,
  //     initialDate: DateTime(2000),
  //     firstDate: DateTime(1950),
  //     lastDate: DateTime.now(),
  //   );

  //   if (pickedDate != null) {
  //     controller.text =
  //         "${pickedDate.day.toString().padLeft(2, '0')}-"
  //         "${pickedDate.month.toString().padLeft(2, '0')}-"
  //         "${pickedDate.year}";
  //     isDobPicked = true;
  //   }
  // }
  Future<void> selectDob(
    BuildContext context,
    TextEditingController controller,
  ) async {
    DateTime today = DateTime.now();

    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: DateTime(1950),
      lastDate: today,

      builder: (context, child) {
        return Theme(
          data: ThemeData.light().copyWith(
            colorScheme: ColorScheme.light(
              primary: AppColor.appRedClr, // header bg + selected date
              onPrimary: AppColor.white, // header text
              onSurface: Colors.black, // calendar text
            ),
          ),
          child: child!,
        );
      },
    );

    if (pickedDate != null) {
      controller.text =
          "${pickedDate.day.toString().padLeft(2, '0')}-"
          "${pickedDate.month.toString().padLeft(2, '0')}-"
          "${pickedDate.year}";
      isDobPicked = true;
    }
  }

  //Pdf file picker method
  static Future<File?> pickPdfFile() async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['pdf'],
      );

      if (result != null && result.files.single.path != null) {
        return File(result.files.single.path!);
      }
      return null; // user cancelled
    } catch (e) {
      debugPrint('PDF Picker Error: $e');
      return null;
    }
  }

  static String getFileName(File file) {
    return file.path.split('/').last;
  }

  static String? formatDobForApi(String? dob) {
    if (dob == null || dob.isEmpty) return null;

    // Remove any spaces
    dob = dob.trim();

    // Check for garbage values like "0031-06-23"
    if (dob.startsWith('00') || dob.contains('0031')) {
      debugPrint('Invalid DOB (garbage value): $dob');
      return null;
    }

    try {
      // Try multiple parsing approaches
      DateTime? parsedDate;

      // Approach 1: Direct DateTime.parse (for ISO format)
      try {
        parsedDate = DateTime.parse(dob);
      } catch (e) {
        // Not ISO format, try other formats
      }

      // Approach 2: Check for dd-MM-yyyy
      if (parsedDate == null && dob.contains('-')) {
        List<String> parts = dob.split('-');
        if (parts.length == 3) {
          int? day = int.tryParse(parts[0]);
          int? month = int.tryParse(parts[1]);
          int? year = int.tryParse(parts[2]);

          if (day != null && month != null && year != null) {
            // Validate reasonable year (1900- current year)
            if (year >= 1900 && year <= DateTime.now().year) {
              parsedDate = DateTime(year, month, day);
            }
          }
        }
      }

      // Approach 3: Check for dd/MM/yyyy
      if (parsedDate == null && dob.contains('/')) {
        List<String> parts = dob.split('/');
        if (parts.length == 3) {
          int? day = int.tryParse(parts[0]);
          int? month = int.tryParse(parts[1]);
          int? year = int.tryParse(parts[2]);

          if (day != null && month != null && year != null) {
            if (year >= 1900 && year <= DateTime.now().year) {
              parsedDate = DateTime(year, month, day);
            }
          }
        }
      }

      if (parsedDate != null) {
        // Additional validation: Date should not be in future
        if (parsedDate.isAfter(DateTime.now())) {
          debugPrint('DOB is in future: $parsedDate');
          return null;
        }

        // Convert to yyyy-MM-dd
        return DateFormat('yyyy-MM-dd').format(parsedDate);
      }

      return null; // Could not parse
    } catch (e) {
      debugPrint('Error validating DOB: $e');
      return null;
    }
  }

  static String? formatYyyyMmDdToDdMmYyyy(String? dateStr) {
    if (dateStr == null || dateStr.isEmpty) return null;

    try {
      // Direct parsing - DateTime.parse can handle yyyy-MM-dd
      DateTime date = DateTime.parse(dateStr.trim());

      // Format to dd-MM-yyyy
      String day = date.day.toString().padLeft(2, '0');
      String month = date.month.toString().padLeft(2, '0');
      String year = date.year.toString();

      return '$day-$month-$year';
    } catch (e) {
      debugPrint('Cannot format date "$dateStr": $e');
      return null;
    }
  }

  //loader
  static void loaderDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Center(
        child: Material(
          color: Colors.transparent,

          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppColor.white,
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7),
                  child: CircularProgressIndicator(
                    color: AppColor.appBlueClr,
                    strokeWidth: 3,
                  ),
                ),
              ),
              const SizedBox(height: 10),
              const CustomText(
                text: 'Loading...',
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void hideDialog(BuildContext context) {
    Navigator.pop(context);
  }

  static void showCupertinoPicker({
    required BuildContext context,
    required Widget child,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => SizedBox(height: 260, child: child),
    );
  }
 static String textFormatDateToReadable(String? dateString) {
    if (dateString == null || dateString.isEmpty) return '- - - -';

    try {
      final date = DateTime.parse(dateString);
      return DateFormat('MMMM dd, yyyy').format(date);
    } catch (e) {
      return '- - - -';
    }
  }
 static String formatTime12H(DateTime time) {
    return DateFormat('hh:mm a').format(time);
  }
static  void clearAllFilters(BuildContext context) {
    context.read<GenderCubit>().clear();
    context.read<CategoryCubit>().clear();
    context.read<SelectedJobCategoryCubit>().clear();
    context.read<SelectedJobTypeCubit>().clear();
    context.read<SelectedStateCubit>().clear();
    context.read<SelectedCityCubit>().clear();
  }



  static String extractYoutubeId(String url) {
    final uri = Uri.parse(url);
    try{
      if (uri.queryParameters['v'] != null) {
        return uri.queryParameters['v']!;
      }

      // youtu.be/xxxx
      if (uri.host.contains('youtu.be')) {
        return uri.pathSegments.last;
      }
      return '';
    }catch(e){

      print(e.toString());
      return 'N/A';
    }





  }
  String youtubeThumbnail(String videoUrl) {
    final id = extractYoutubeId(videoUrl);
    return "https://img.youtube.com/vi/$id/hqdefault.jpg";
  }
 static String joinWithPlus(List<String> items) {
    return items.join('+');
  }
 static String calculateAgeFromDobString(String dob) {
    // expecting dd-MM-yyyy
    final parts = dob.split('-');
    if (parts.length != 3) return '';

    final int day = int.parse(parts[0]);
    final int month = int.parse(parts[1]);
    final int year = int.parse(parts[2]);

    final birthDate = DateTime(year, month, day);
    final today = DateTime(2026, 1, 30); // test ke liye

    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month && today.day < birthDate.day)) {
      age--;
    }

    return age.toString();
  }

 static String idsToCommaString<T>({
    required List<T> list,
    required int Function(T) getId,
  }) {
    if (list.isEmpty) return '';
    return list.map((e) => getId(e)).join(',');
  }
  static String timeAgo(String dateString) {
    // Define the format of your input string
    DateFormat format = DateFormat("yyyy-MM-dd hh:mm a");
    DateTime dateTime = format.parse(dateString);

    Duration diff = DateTime.now().difference(dateTime);

    if (diff.inSeconds < 60) return '${diff.inSeconds} Sec. ago';
    if (diff.inMinutes < 60) return '${diff.inMinutes} Mint ago';
    if (diff.inHours < 24) return '${diff.inHours} Hours ago';
    if (diff.inDays < 7) return '${diff.inDays} Day ago';
    if (diff.inDays < 30) return '${(diff.inDays / 7).floor()} Week ago';
    if (diff.inDays < 365) return '${(diff.inDays / 30).floor()} Month ago';
    return '${(diff.inDays / 365).floor()} Year ago';
  }

}
