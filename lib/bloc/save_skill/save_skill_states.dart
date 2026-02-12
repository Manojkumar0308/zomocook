import '../tabs_bloc/models/common_response.dart';

abstract class SaveSkillStates {}
class SaveSkillInitialState extends SaveSkillStates {}
class SaveSkillLoadingState extends SaveSkillStates {}
class SaveSkillSuccessState extends SaveSkillStates{
  final CommonResponseModel commonResponseModel;

  SaveSkillSuccessState(this.commonResponseModel);

}
class SaveSkillErrorState extends SaveSkillStates{
  final String err;
  SaveSkillErrorState(this.err);
}