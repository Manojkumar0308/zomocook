import 'load_skill_model.dart';

abstract class LoadSkillStates {}
class LoadSkillInitial extends LoadSkillStates{}
class LoadSkillLoading extends LoadSkillStates{}
class LoadSkillSuccess extends LoadSkillStates{
  final LoadSkillModel model;
  LoadSkillSuccess(this.model);
}
class LoadSkillError extends LoadSkillStates{
  final String err;
  LoadSkillError(this.err);
}


