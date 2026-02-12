import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

abstract class UploadDocState {}

class UploadDocInitialState extends UploadDocState {}

class UploadDocLoadingState extends UploadDocState {}

class UploadDocSuccessState extends UploadDocState {
  final CommonResponseModel responseModel;

  UploadDocSuccessState(this.responseModel);
}

class UploadDocErrorState extends UploadDocState {
  final String error;

  UploadDocErrorState(this.error);
}
