import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

abstract class RemoveJobStates {}
class RemoveJobInitial extends RemoveJobStates{}
class RemoveJobLoading extends RemoveJobStates{
  final int id;
  RemoveJobLoading(this.id);
}
class RemoveJobSuccess extends RemoveJobStates{
  final CommonResponseModel commonResponseModel;
  RemoveJobSuccess(this.commonResponseModel);
}
class RemoveJobError extends RemoveJobStates{
  final String err;

  RemoveJobError(this.err);
}