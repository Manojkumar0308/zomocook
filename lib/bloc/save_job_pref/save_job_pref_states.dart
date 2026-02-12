import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

abstract class SaveJobPrefStates {}
class SaveJobPrefInitialState extends SaveJobPrefStates {}
class SaveJobPrefLoadingState extends SaveJobPrefStates {}
class SaveJobPrefSuccessState extends SaveJobPrefStates{
  final CommonResponseModel commonResponseModel;

  SaveJobPrefSuccessState(this.commonResponseModel);
}
class SaveJobPrefErrorState extends SaveJobPrefStates{
  final String err;
  SaveJobPrefErrorState(this.err);
}