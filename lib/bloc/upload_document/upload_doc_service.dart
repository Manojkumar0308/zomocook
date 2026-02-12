import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';
import 'package:zomocook_user/utils/api_endpoints.dart';

import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';

class DocumentUploadService {
  Future<CommonResponseModel?> uploadDocuments({
    required BuildContext context,
    required String idProofType,
    required String tab,
    File? idProof,
    File? addressProof,
    File? policeVerification,
    File? resume,
    File? academicCertificate,
    File? experienceCertificate,
  }) async {
    Dio dio = Dio();

    // Add pretty logging
    dio.interceptors.add(LogInterceptor(
      requestBody: true,
      responseBody: true,
      requestHeader: true,
      responseHeader: true,
    ));

    try {
      final url = ApiEndpoints.baseUrl + ApiEndpoints.saveForm;
      final token = context.read<LoginCubit>().bearerToken;
      final userId = context.read<CompleteProfileCubit>().userId;
      FormData formData = FormData();

      formData.fields.addAll([
        MapEntry("id", userId.toString()),
        MapEntry("tab", tab),
        MapEntry("id_proof_type", idProofType),
      ]);

      Future<void> addFile(String key, File? file) async {
        if (file != null) {
          formData.files.add(
            MapEntry(
              key,
              await MultipartFile.fromFile(
                file.path,
                filename: file.path.split('/').last,
              ),
            ),
          );
        }
      }

      // Only add files that are not null (newly picked files)
      await addFile("id_proof", idProof);
      await addFile("address_proof", addressProof);
      await addFile("police_verification", policeVerification);
      await addFile("resume", resume);
      await addFile("academic_certificate", academicCertificate);
      await addFile("experience_certificate", experienceCertificate);

      /// DEBUG
      debugPrint("═══════════════════════════════════════");
      debugPrint("UPLOADING DOCUMENTS:");
      for (var f in formData.files) {
        debugPrint("FILE => ${f.key} : ${f.value.filename}");
      }
      for (var f in formData.fields) {
        debugPrint("FIELD => ${f.key} : ${f.value}");
      }
      debugPrint("═══════════════════════════════════════");

      final response = await dio.post(
        url,
        data: formData,
        options: Options(
          contentType: "multipart/form-data",
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
        ),
      );
      debugPrint('response of upload document ${response.data}');
      return CommonResponseModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('DioException in document upload --->');
      debugPrint('Status Code: ${e.response?.statusCode}');
      debugPrint('Response Data: ${e.response?.data}');
      debugPrint('Error Message: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('error in document upload --->$e');
      return null;
    }
  }
}