import 'cooking_skills_model.dart';
import 'skills_by_cat.dart';

abstract class CookingSkillsStates {}

class CookingSkillInitial extends CookingSkillsStates {}

class CookingSkillLoading extends CookingSkillsStates {}

class CookingSkillSuccess extends CookingSkillsStates {
  final SkillsPrefModel model;

  CookingSkillSuccess(this.model);
}

class CookingSkillError extends CookingSkillsStates {
  final String err;

  CookingSkillError(this.err);
}

//Skill by Cat states

abstract class SkillByCatStates {}

class SkillByCatInitial extends SkillByCatStates {}

class SkillByCatLoading extends SkillByCatStates {}

class SkillByCatSuccess extends SkillByCatStates {
  final SkillsByCatModel model;

  SkillByCatSuccess(this.model);
}

class SkillByCatError extends SkillByCatStates {
  final String err;

  SkillByCatError(this.err);
}
