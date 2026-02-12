import 'package:flutter_bloc/flutter_bloc.dart';

import 'choose_me_model.dart';
import 'choose_me_state.dart';

class ChooseMeCubit extends Cubit<ChooseMeState> {
  ChooseMeCubit() : super(ChooseMeState([ChooseMeModel()]));

  void addSection() {
    final updatedList = List<ChooseMeModel>.from(state.list)
      ..add(ChooseMeModel());

    emit(ChooseMeState(updatedList));
  }
  void setPrefilled(List<String> values) {
    final list = values
        .map((e) => ChooseMeModel()
      ..chooseMeController.text = e)
        .toList();

    emit(ChooseMeState(list.isEmpty
        ? [ChooseMeModel()]
        : list));
  }


  void removeSection(int index) {
    if (state.list.length == 1) return; // first mandatory

    state.list[index].dispose();

    final updatedList = List<ChooseMeModel>.from(state.list)..removeAt(index);

    emit(ChooseMeState(updatedList));
  }

  void clearAll() {
    for (final e in state.list) {
      e.dispose();
    }
    emit(ChooseMeState([]));
  }


  @override
  Future<void> close() {
    for (final e in state.list) {
      e.dispose();
    }
    return super.close();
  }
}
