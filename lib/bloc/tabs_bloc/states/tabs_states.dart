import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import '../models/basic_tab_model.dart';

abstract class TabsBasicStates {}
class BasicInitialState extends TabsBasicStates{}
class BasicLoadingState extends TabsBasicStates{}
class BasicSuccessState extends TabsBasicStates{
  final BasicTabModel basicTabModel;

  BasicSuccessState(this.basicTabModel);
}
class BasicErrorState extends TabsBasicStates{
  final String err;
  BasicErrorState(this.err);
}



abstract class SaveBasicStates {}
class SaveBasicInitialState extends SaveBasicStates{}
class SaveBasicLoadingState extends SaveBasicStates{}
class SaveBasicSuccessState extends SaveBasicStates{
  final CommonResponseModel commonResponseModel;

  SaveBasicSuccessState(this.commonResponseModel);
}
class SaveBasicErrorState extends SaveBasicStates{
  final String err;
  SaveBasicErrorState(this.err);
}