import '../../../bloc/cooking_skills/cooking_skill_cubit.dart';

class SkillSectionModel {
  String? selectedCategoryName;
  int? selectedCategoryId;
  bool showSkills;
  final SkillByCatCubit skillByCatCubit;
  final SkillCatMultiCubit skillCatMultiCubit;

  SkillSectionModel({
    this.selectedCategoryName,
    this.selectedCategoryId,
    this.showSkills = false,
    required this.skillByCatCubit,
    required this.skillCatMultiCubit,
  });
  String getSelectedSkillIdsAsString() {
    final skills = skillCatMultiCubit.state;
    return skills.map((e) => e.id.toString()).join(',');
  }
}
