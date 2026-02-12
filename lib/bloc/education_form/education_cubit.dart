import 'package:flutter_bloc/flutter_bloc.dart';

import 'education_model.dart';
import 'education_state.dart';

class EducationCubit extends Cubit<EducationState> {
  EducationCubit() : super(EducationState([EducationModel()]));


  void addSection() {
    final updatedList = List<EducationModel>.from(state.list)..add(EducationModel());
    emit(EducationState(updatedList));

  }

  void removeSection(int index) {
    if (state.list.length == 1) return; 

    state.list[index].dispose();

    final updatedList = List<EducationModel>.from(state.list)
      ..removeAt(index);

    emit(EducationState(updatedList));
  }
void clearAll() {
  for (final e in state.list) {
    e.dispose();
  }
  emit(EducationState([]));
}



  @override
  Future<void> close() {
    for (final e in state.list) {
      e.dispose();
    }
    return super.close();
  }
}