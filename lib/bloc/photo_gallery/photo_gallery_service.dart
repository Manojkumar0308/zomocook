import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../service/dio_service.dart';
import '../../utils/api_endpoints.dart';
import '../complete_profile/complete_profile_cubit.dart';
import '../login/login_cubit.dart';
import '../tabs_bloc/models/common_response.dart';
import 'load_gallery_model.dart';

class PhotoGalleryService {
  static Future<CommonResponsePhotoModel?> savePhotos({
    required BuildContext context,
    required String tab,

    required List<File> images, // Add images parameter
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
      ]);

      // Add all images with same key "images"
      for (var image in images) {
        formData.files.add(
          MapEntry(
            "image[]", // Same key for all images (no index)
            await MultipartFile.fromFile(
              image.path,
              filename: image.path.split('/').last,
            ),
          ),
        );
      }

      /// DEBUG
      debugPrint("═══════════════════════════════════════");
      debugPrint("UPLOADING PHOTOS:");
      debugPrint("Total Images: ${images.length}");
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

      return CommonResponsePhotoModel.fromJson(response.data);
    } on DioException catch (e) {
      debugPrint('DioException in photo upload --->');
      debugPrint('Status Code: ${e.response?.statusCode}');
      debugPrint('Response Data: ${e.response?.data}');
      debugPrint('Error Message: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('Error in save photos: $e');
      return null;
    }
  }

  static Future<LoadGalleryModel?> loadGallery({required BuildContext context, required String tab})async{
    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.tabForm;
      final token = context.read<LoginCubit>().bearerToken;
      final userId =context.read<CompleteProfileCubit>().userId;
      ApiServiceDio api = ApiServiceDio();
      final body = {
        "id":userId.toString(),
        "tab":tab
      };
      final headers =  {'Authorization': 'Bearer $token',};
      final response  = await api.post(url, context,body: body, headers: headers);
      if (response is Map<String, dynamic>) {
        return LoadGalleryModel.fromJson(response);
      } else {
        debugPrint('Unexpected response type: ${response.runtimeType}');
        return null;
      }

    }catch(e,stackTrace){
      debugPrint('load gallery api exception in $tab $e ');
      debugPrint('═══════════════════════════════════════════════');
      debugPrint('load galley  api exception in $tab');
      debugPrint('Error: $e');
      debugPrint('StackTrace: $stackTrace');
      debugPrint('═══════════════════════════════════════════════');
      return null;
    }
  }
 static Future<CommonResponseModel?> deleteImage({required BuildContext context, required String imageId}) async {

    try{
      final url = ApiEndpoints.baseUrl + ApiEndpoints.deletedImage;
      final token = context.read<LoginCubit>().bearerToken;
      final body = {
        "id":imageId
      };
      final headers =  {'Authorization': 'Bearer $token',};
      final response  = await ApiServiceDio().post(url, context,body: body, headers: headers);
      if(response!=null){
        return CommonResponseModel.fromJson(response);
      }else{
        return null;
      }
    }catch(e){
      debugPrint('delete image api exception in $imageId $e ');
      return null;
    }
  }

}