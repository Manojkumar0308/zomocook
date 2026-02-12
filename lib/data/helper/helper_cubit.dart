import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';

part 'helper_cubit_state.dart';

class HelperCubit extends Cubit<HelperCubitState> {
  HelperCubit() : super(HelperCubitInitial());

  Future<void> launchAppUrl(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $url');
    }
  }

  Future<void> makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    await launchUrl(launchUri);
  }

  Future<void> openWhatsApp({required String phoneNumber}) async {
    final cleanNumber = phoneNumber.replaceAll('+', '');

    final Uri uri = Uri.parse("https://wa.me/$cleanNumber");

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Fluttertoast.showToast(msg: e.toString());
    }
  }

  //open mail
  Future<void> openMail({required String email}) async {
    final Uri mailUri = Uri(scheme: 'mailto', path: email);

    try {
      await launchUrl(mailUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      Fluttertoast.showToast(
        msg: e.toString(),
        toastLength: Toast.LENGTH_SHORT,
        gravity: ToastGravity.BOTTOM,
        backgroundColor: Colors.black87,
        textColor: Colors.white,
      );
    }
  }
}
