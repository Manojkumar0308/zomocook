import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../job_list/model/job_list_model.dart';
import '../text_update_cubit/text_update_cubit.dart';
import 'cooking_skill_Service.dart';
import 'cooking_skills_states.dart';

class CookingSkillCubit extends Cubit<CookingSkillsStates> {
  CookingSkillCubit() : super(CookingSkillInitial());
  Future<void> getSkills({
    required BuildContext context,
    required String tab,
  }) async {
    try {
      emit(CookingSkillLoading());
      final response = await CookingSkillService.fetchSkills(
        context: context,
        tab: tab,
      );
      if (response != null && response.status == true) {
        emit(CookingSkillSuccess(response));
      } else {
        emit(CookingSkillError('Something went wrong'));
      }
    } catch (e) {
      emit(CookingSkillError(e.toString()));
    }
  }
}

class CookingPrefMultiCubit extends Cubit<List<SelectedItem>> {
  CookingPrefMultiCubit() : super([]);

  void toggle(int id, String name) {
    if (state.any((e) => e.id == id)) {
      emit(state.where((e) => e.id != id).toList());
    } else {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }

  void add(int id, String name) {
    if (!state.any((e) => e.id == id)) {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }

  void removeById(int id) {
    emit(state.where((e) => e.id != id).toList());
  }

  void clear() => emit([]);
}

//Skill By Cat cubit
class SkillByCatCubit extends Cubit<SkillByCatStates> {
  SkillByCatCubit() : super(SkillByCatInitial());
  Future<void> getSkills({
    required BuildContext context,
    required String id,
  }) async {
    try {
      emit(SkillByCatLoading());
      final response = await CookingSkillService.fetchSkillsByCat(
        context: context,
        id: id,
      );
      if (response != null && response.status == true) {
        emit(SkillByCatSuccess(response));
      } else {
        emit(SkillByCatError('Something went wrong'));
      }
    } catch (e) {
      emit(SkillByCatError(e.toString()));
    }
  }
}

class SkillCatMultiCubit extends Cubit<List<SelectedItem>> {
  SkillCatMultiCubit() : super([]);

  void toggle(int id, String name) {
    if (state.any((e) => e.id == id)) {
      emit(state.where((e) => e.id != id).toList());
    } else {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }

  void add(int id, String name) {
    if (!state.any((e) => e.id == id)) {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }

  void removeById(int id) {
    emit(state.where((e) => e.id != id).toList());
  }

  void clear() => emit([]);
}
