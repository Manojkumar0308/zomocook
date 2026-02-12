import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:zomocook_user/utils/helper.dart';

import '../bloc/errors/error_cubit.dart';

class ApiServiceDio {
  final Dio _dio = Dio(
    BaseOptions(
      connectTimeout: Duration(seconds: 30),
      receiveTimeout: Duration(seconds: 30),
    ),
  );
  ApiServiceDio() {
    if (!kReleaseMode) {
      _dio.interceptors.add(PrettyDioLogger());

      _dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
  }
  Future<dynamic> get(
    String url,
    BuildContext context, {
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.get(url, options: Options(headers: headers));

      return response.data;

    }
    on SocketException {
      context.read<ErrorCubit>().setError('No Internet Connection');
      Helper.showSnackBar(context, "No Internet Connection", Colors.red);
    }
    on DioException catch (e) {
      String errorMessage = "Something went wrong";

      if (e.response != null && e.response?.data != null) {
        final data = e.response?.data;

        if (data is Map && data.containsKey('message')) {
          errorMessage = data['message'].toString();
        }
      }
      context.read<ErrorCubit>().setError(errorMessage);
      Fluttertoast.showToast(msg: errorMessage,toastLength: Toast.LENGTH_SHORT,timeInSecForIosWeb:3);
    }
  }

  Future<dynamic> post(
    String url,
    BuildContext context, {
    Map<String, dynamic>? body,
    Map<String, dynamic>? headers,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: body, // null allowed
        options: Options(
          headers: headers, // null allowed
        ),
      );
      return response.data;
    } on SocketException {
      context.read<ErrorCubit>().setError("No Internet Connection");
      Helper.showSnackBar(context, "No Internet Connection", Colors.red);
    } on DioException catch (e) {
      String errorMessage = "Something went wrong";

      final data = e.response?.data;
      if (data is Map && data['message'] != null) {
        errorMessage = data['message'].toString();
      }else if (data is List && data.isNotEmpty) {
        // If it's a list of errors
        errorMessage = data.first.toString();
      }
      context.read<ErrorCubit>().setError(errorMessage);
      Fluttertoast.showToast(msg: errorMessage,toastLength: Toast.LENGTH_SHORT,timeInSecForIosWeb:3);
      return e.response?.data;
    }
  }
}
