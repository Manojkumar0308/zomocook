import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

abstract class SaveJobStates {}
class SaveJobInitial extends SaveJobStates{}
class SaveJobLoading extends SaveJobStates{}
class SaveJobSuccess extends SaveJobStates{
  final CommonResponseModel commonResponseModel;

  SaveJobSuccess(this.commonResponseModel);
}
class SaveJobError extends SaveJobStates{
  final String err;

  SaveJobError(this.err);
}