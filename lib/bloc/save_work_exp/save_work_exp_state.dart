import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

abstract class SaveWorkExpStates {}
class SaveWorkExpInitialState extends SaveWorkExpStates {}
class SaveWorkExpLoadingState extends SaveWorkExpStates {}
class SaveWorkExpSuccessState extends SaveWorkExpStates{
  final CommonResponseModel commonResponseModel;

  SaveWorkExpSuccessState(this.commonResponseModel);
}
class SaveWorkExpErrorState extends SaveWorkExpStates{
  final String err;
  SaveWorkExpErrorState(this.err);
}