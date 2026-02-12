import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'photo_gallery_service.dart';
import 'photo_gallery_states.dart';


class PhotoGalleryUploadCubit extends Cubit<PhotoGalleryUploadState> {
  PhotoGalleryUploadCubit() : super(PhotoGalleryUploadInitial());

  Future<void> uploadPhotos({
    required BuildContext context,
    required String tab,
    required List<File> images,
  }) async {
    try {
      if (images.isEmpty) {
        emit(PhotoGalleryUploadError('Please select at least one image'));
        return;
      }

      emit(PhotoGalleryUploadLoading());

      final response = await PhotoGalleryService.savePhotos(
        context: context,
        tab: tab,
        images: images,
      );

      if (response != null && response.success == true) {
        emit(PhotoGalleryUploadSuccess(response));
      } else {
        emit(PhotoGalleryUploadError(
            response?.message ?? 'Something went wrong'));
      }
    } catch (e) {
      emit(PhotoGalleryUploadError(e.toString()));
    }
  }
}

class LoadGalleryCubit extends Cubit<LoadGalleryState>{
  LoadGalleryCubit():super(LoadGalleryInitial());
  int? deletingId;

  Future<void> fetchGallery({required BuildContext context,required String tab})async{
    try{
      emit(LoadGalleryLoading());
      final response = await PhotoGalleryService.loadGallery(context: context, tab: tab);
      if(response!=null && response.status==true){
        emit(LoadGallerySuccess(response));
      }
    }catch(e){
      emit(LoadGalleryError(e.toString()));
    }
  }

  Future<void> delImg({required BuildContext context,required String imageId})async{
    try{
      deletingId = int.parse(imageId);
      emit(DeleteImgLoading(imageId));

      final response = await PhotoGalleryService.deleteImage(context: context, imageId: imageId);
      if(response!=null && response.status==true){


        deletingId = null;
        emit(DeleteImgSuccess(response));
      }else{
        deletingId = null;
        emit(DeleteImgError(response?.message??'Something went wrong'));
      }
    }catch(e){
      deletingId = null;
      emit(DeleteImgError(e.toString()));
    }
  }

}