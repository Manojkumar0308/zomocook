import 'package:flutter_bloc/flutter_bloc.dart';

import '../load_work_exp/load_work_exp_model.dart';
import 'work_experience_model.dart';
import 'work_experience_state.dart';

class WorkExperienceCubit extends Cubit<WorkExperienceState> {
  WorkExperienceCubit() : super(WorkExperienceState([WorkExperienceModel()]));

  List<int> getSelectedPositionIdsExcept(int currentIndex, List<PositionList> positionList) {
    final selectedIds = state.list
        .asMap()
        .entries
        .where((entry) => entry.key != currentIndex) // skip current index
        .map((entry) {
          final val = entry.value.position.text; // text me selected position
          final found = positionList.firstWhere(
            (pos) => pos.name == val,
            orElse: () => PositionList(id: -1, name: '')
          );
          return found.id ?? -1;
        })
        .where((id) => id != -1)
        .toList();
    return selectedIds;
  }
  void addSection() {
   final updatedList = List<WorkExperienceModel>.from(state.list)..add(WorkExperienceModel());
   emit(WorkExperienceState(updatedList));

  }

  void removeSection(int index) {
    if (state.list.length == 1) return; // first mandatory

    state.list[index].dispose();

    final updatedList = List<WorkExperienceModel>.from(state.list)
      ..removeAt(index);

    emit(WorkExperienceState(updatedList));
  }
void clearAll() {
  for (final e in state.list) {
    e.dispose();
  }
  emit(WorkExperienceState([]));
}


  @override
  Future<void> close() {
    for (final e in state.list) {
      e.dispose();
    }
    return super.close();
  }
}