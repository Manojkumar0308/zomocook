import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../utils/api_endpoints.dart';

class ProfileService {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: ApiEndpoints.baseUrl, // e.g. https://example.com/
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );

  static Future<dynamic> completeProfile({
    required BuildContext context,

    required String name,
    required String phoneNo,
    required String email,
    required String dob,
    required String gender,

    required int jobTypeId,
    required int jobCategoryId,
    required int stateId,
    required int cityId,

    required String address,

    required File? profileImage,
    required File? idProof,
    required File? academicCertificate,
    required File? experienceCertificate,
    required File? resume,

    required String token,
  }) async {
    try {
      final formData = FormData.fromMap({
        "name": name,
        "phone_no": phoneNo,
        "email_id": email,
        "dob": dob,
        "gender": gender,
        "job_type_id": jobTypeId,
        "job_category_id": jobCategoryId,
        "state_id": stateId,
        "city_id": cityId,
        "address": address,

        if (profileImage != null)
          "profile_image": await MultipartFile.fromFile(
            profileImage.path,
            filename: profileImage.path.split('/').last,
          ),

        if (idProof != null)
          "id_proof": await MultipartFile.fromFile(
            idProof.path,
            filename: idProof.path.split('/').last,
          ),

        if (academicCertificate != null)
          "academic_certificate": await MultipartFile.fromFile(
            academicCertificate.path,
            filename: academicCertificate.path.split('/').last,
          ),

        if (experienceCertificate != null)
          "experience_certificate": await MultipartFile.fromFile(
            experienceCertificate.path,
            filename: experienceCertificate.path.split('/').last,
          ),

        if (resume != null)
          "resume": await MultipartFile.fromFile(
            resume.path,
            filename: resume.path.split('/').last,
          ),
      });

      final response = await _dio.post(
        ApiEndpoints.updateProfile,
        data: formData,
        options: Options(
          headers: {
            "Authorization": "Bearer $token",
            "Accept": "application/json",
          },
          contentType: 'multipart/form-data',
        ),
      );

      return {
        "status": response.data['status'] ?? true,
        "message": response.data['message'] ?? "Success",
        "data": response.data,
      };
    } on DioException catch (e) {
      debugPrint("API ERROR: ${e.response?.data}");
      if (e.response != null && e.response?.data != null) {
        return {
          "status": false,
          "message":
              e.response?.data['message'] ??
              e.response?.data['error'] ??
              "Something went wrong",
          "data": e.response?.data,
        };
      }

      return {"status": false, "message": e.message ?? "Network error"};
    } catch (e) {
      debugPrint("ERROR: $e");
      return {"status": false, "message": e.toString()};
    }
  }
}
