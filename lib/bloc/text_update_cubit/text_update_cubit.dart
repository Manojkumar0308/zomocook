import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:io';

import '../cooking_skills/cooking_skill_cubit.dart';
import '../cooking_skills/cooking_skills_states.dart';
import '../cooking_skills/skills_by_cat.dart';
import '../load_skill/load_skill_model.dart';

class GenderCubit extends Cubit<SelectedItem?> {
  GenderCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class MaritalStatusCubit extends Cubit<SelectedItem?> {
  MaritalStatusCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class CategoryCubit extends Cubit<SelectedItem?> {
  CategoryCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectedJobCategoryCubit extends Cubit<SelectedItem?> {
  SelectedJobCategoryCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectedJobTypeCubit extends Cubit<SelectedItem?> {
  SelectedJobTypeCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectedStateCubit extends Cubit<SelectedItem?> {
  SelectedStateCubit() : super(null);

  void update(int id, String name) {
    debugPrint('STATE SAVED => id=$id name=$name');
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectedCityCubit extends Cubit<SelectedItem?> {
  SelectedCityCubit() : super(null);

  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectedJobPositionCubit extends Cubit<SelectedItem?> {
  SelectedJobPositionCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectExperienceRangeCubit extends Cubit<SelectedItem?> {
  SelectExperienceRangeCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class SelectSalaryRangeCubit extends Cubit<SelectedItem?> {
  SelectSalaryRangeCubit() : super(null);
  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() {
    emit(null);
  }
}

class LanguageCubit extends Cubit<List<SelectedItem?>> {
  LanguageCubit() : super([]);

  void addLanguage(int id, String name) {
    final exists = state.any((item) => item?.id == id);
    if (!exists) {
      emit([...state, SelectedItem(id: id, name: name)]);
    }
  }

  void removeLanguage(int id) {
    emit(state.where((item) => item?.id != id).toList());
  }

  void clearAll() {
    emit([]);
  }
}

class BoolCubit extends Cubit<bool> {
  BoolCubit() : super(false);

  void setTrue() => emit(true);
  void setFalse() => emit(false);
  void toggle() => emit(!state);
}

class SkillCategoryCubit extends Cubit<SelectedItem?> {
  SkillCategoryCubit() : super(null);

  void update(int id, String name) {
    emit(SelectedItem(id: id, name: name));
  }

  void clear() => emit(null);
}

class TabIndexCubit extends Cubit<int> {
  TabIndexCubit() : super(0); // default tab index 0

  void setIndex(int index) => emit(index);
}

class DropdownState {
  final bool isOpen;
  final String? selectedValue;

  DropdownState({this.isOpen = false, this.selectedValue});

  DropdownState copyWith({bool? isOpen, String? selectedValue}) {
    return DropdownState(
      isOpen: isOpen ?? this.isOpen,
      selectedValue: selectedValue ?? this.selectedValue,
    );
  }
}

class DropdownCubit extends Cubit<DropdownState> {
  DropdownCubit() : super(DropdownState());

  void toggle() {
    emit(state.copyWith(isOpen: !state.isOpen));
  }

  void select(String value) {
    emit(state.copyWith(selectedValue: value, isOpen: false));
  }

  void closed() {
    emit(state.copyWith(isOpen: false));
  }
}

class SelectedItem {
  final int? id;
  final String? name;

  const SelectedItem({this.id, this.name});

  bool get isSelected => id != null && name != null;
}

class SkillSection {
  final TextEditingController categoryController;
  SelectedItem? selectedCategory;
  List<Map<String, dynamic>> skills;

  SkillSection({
    required this.categoryController,
    this.selectedCategory,
    this.skills = const [],
  });
}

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
  }) : skillByCatCubit = SkillByCatCubit(),
       skillCatMultiCubit = SkillCatMultiCubit();

  String getSelectedSkillIdsAsString() {
    final skills = skillCatMultiCubit.state; // List<SelectedItem>
    if (skills.isEmpty) return '';
    return skills.map((e) => e.id.toString()).join(',');
  }
}

class SkillSectionCubit extends Cubit<List<SkillSectionModel>> {
  SkillSectionCubit() : super([]);

  void addSection() {
    emit([...state, SkillSectionModel()]);
  }

  void removeSection(int index) {
    final updated = List<SkillSectionModel>.from(state);
    updated.removeAt(index);
    emit(updated);
  }

  void resetSection(int index) {
    final updated = List<SkillSectionModel>.from(state);
    updated[index] = SkillSectionModel();
    emit(updated);
  }

  void selectCategory(int index, dynamic val) {
    final updated = List<SkillSectionModel>.from(state);
    updated[index].selectedCategoryName = val.name;
    updated[index].selectedCategoryId = val.id;
    updated[index].showSkills = true;
    emit(updated);
  }

  List<int> getSelectedCategoryIds() {
    return state.map((e) => e.selectedCategoryId).whereType<int>().toList();
  }

  Map<String, String> buildSkillsMap() {
    final Map<String, String> skillsMap = {};

    for (int i = 0; i < state.length; i++) {
      final section = state[i];
      final skillString = section.getSelectedSkillIdsAsString();

      if (skillString.isNotEmpty) {
        skillsMap[i.toString()] = skillString;
      }
    }

    return skillsMap;
  }

  String buildSkillCategoryString() {
    final ids = state
        .where((s) => s.selectedCategoryId != null)
        .map((s) => s.selectedCategoryId.toString())
        .join(',');

    return ids;
  }

  // Missing method 1: addNewSection (used in prefillData)
  void addNewSection() {
    emit([...state, SkillSectionModel()]);
  }

  // Missing method 2: clearAllSections (used in prefillData)
  void clearAllSections() {
    emit([]);
  }

  // Missing method 3: emit (used in save success)
  void emitNewState(List<SkillSectionModel> newState) {
    emit(newState);
  }

  // Helper method to check if a category is already selected
  bool isCategorySelected(int categoryId) {
    return state.any((section) => section.selectedCategoryId == categoryId);
  }

  // Method to get section by category ID
  SkillSectionModel? getSectionByCategoryId(int categoryId) {
    return state.firstWhere(
      (section) => section.selectedCategoryId == categoryId,
      orElse: () => SkillSectionModel(),
    );
  }

  // Method to update skills in a section
  void updateSectionSkills(int index, List<SelectedItem> skills) {
    final updated = List<SkillSectionModel>.from(state);
    updated[index].skillCatMultiCubit.emit(skills);
    emit(updated);
  }

  // Method to get total selected skills count
  int getTotalSelectedSkills() {
    return state.fold(0, (total, section) {
      return total + section.skillCatMultiCubit.state.length;
    });
  }

  // Method to validate if all sections have valid data
  bool isValid() {
    for (final section in state) {
      if (section.selectedCategoryId == null) return false;
      if (section.skillCatMultiCubit.state.isEmpty) return false;
    }
    return state.isNotEmpty;
  }

  // Method to get all selected skills across all sections
  List<SelectedItem> getAllSelectedSkills() {
    return state.expand((section) => section.skillCatMultiCubit.state).toList();
  }

  // Method to clear a specific section
  void clearSection(int index) {
    final updated = List<SkillSectionModel>.from(state);
    updated[index] = SkillSectionModel();
    emit(updated);
  }

  // Method to get selected category names
  List<String> getSelectedCategoryNames() {
    return state
        .where((s) => s.selectedCategoryName != null)
        .map((s) => s.selectedCategoryName!)
        .toList();
  }
}

// class SkillSectionCubit extends Cubit<List<SkillSectionModel>> {
//   SkillSectionCubit() : super([SkillSectionModel()]);
//
//   void addSection() {
//     emit([...state, SkillSectionModel()]);
//   }
//
//   void removeSection(int index) {
//     final updated = List<SkillSectionModel>.from(state);
//     updated.removeAt(index);
//     emit(updated);
//   }
//
//   void resetSection(int index) {
//     final updated = List<SkillSectionModel>.from(state);
//     updated[index] = SkillSectionModel();
//     emit(updated);
//   }
//
//   void selectCategory(int index, dynamic val) {
//     final updated = List<SkillSectionModel>.from(state);
//     updated[index].selectedCategoryName = val.name;
//     updated[index].selectedCategoryId = val.id;
//     updated[index].showSkills = true;
//     emit(updated);
//   }
//
//   List<int> getSelectedCategoryIds() {
//     return state
//         .map((e) => e.selectedCategoryId)
//         .whereType<int>()
//         .toList();
//   }
//
//   Map<String, String> buildSkillsMap() {
//     final Map<String, String> skillsMap = {};
//
//     for (int i = 0; i < state.length; i++) {
//       final section = state[i];
//       final skillString = section.getSelectedSkillIdsAsString();
//
//       if (skillString.isNotEmpty) {
//         skillsMap[i.toString()] = skillString;
//       }
//     }
//
//     return skillsMap;
//   }
//
//   String buildSkillCategoryString() {
//     final ids = state
//         .where((s) => s.selectedCategoryId != null)
//         .map((s) => s.selectedCategoryId.toString())
//         .join(',');
//
//     return ids;
//   }
//
//
//
//
//
//
// }
