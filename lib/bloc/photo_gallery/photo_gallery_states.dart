import '../tabs_bloc/models/common_response.dart';
import 'load_gallery_model.dart';

abstract class PhotoGalleryUploadState {}
abstract class LoadGalleryState {}

class PhotoGalleryUploadInitial extends PhotoGalleryUploadState {}
class LoadGalleryInitial extends LoadGalleryState {}

class PhotoGalleryUploadLoading extends PhotoGalleryUploadState {}
class LoadGalleryLoading extends LoadGalleryState {}

class PhotoGalleryUploadSuccess extends PhotoGalleryUploadState {
  final CommonResponsePhotoModel responseModel;
  PhotoGalleryUploadSuccess(this.responseModel);
}

class LoadGallerySuccess extends LoadGalleryState {
  final LoadGalleryModel responseModel;

  LoadGallerySuccess(this.responseModel,);
}

class DeleteImgLoading extends LoadGalleryState {
  final String imageId;
  DeleteImgLoading(this.imageId);
}
class DeleteImgSuccess extends LoadGalleryState {
  final CommonResponseModel responseModel;
  DeleteImgSuccess(this.responseModel);
}
class DeleteImgError extends LoadGalleryState {
  final String error;
  DeleteImgError(this.error);
}
class PhotoGalleryUploadError extends PhotoGalleryUploadState {
  final String error;
  PhotoGalleryUploadError(this.error);
}
class LoadGalleryError extends LoadGalleryState {
  final String error;
  LoadGalleryError(this.error);
}