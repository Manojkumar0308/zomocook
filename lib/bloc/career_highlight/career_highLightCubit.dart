import 'package:flutter_bloc/flutter_bloc.dart';
import 'career_highlight_model.dart';
import 'career_highlight_state.dart';

class CareerHighLightCubit extends Cubit<CareerHighlightState> {
  CareerHighLightCubit()
    : super(CareerHighlightState([CareerHighlightModel()]));

  void addSection() {
    final updatedList = List<CareerHighlightModel>.from(state.list)
      ..add(CareerHighlightModel());

    emit(CareerHighlightState(updatedList));
  }
  void setPrefilled(List<String> values) {
    final list = values
        .map((e) => CareerHighlightModel()
      ..careerHighlightController.text = e)
        .toList();

    emit(CareerHighlightState(list.isEmpty
        ? [CareerHighlightModel()]
        : list));
  }

  void removeSection(int index) {
    if (state.list.length == 1) return; // first mandatory

    state.list[index].dispose();

    final updatedList = List<CareerHighlightModel>.from(state.list)
      ..removeAt(index);

    emit(CareerHighlightState(updatedList));
  }

  void clearAll() {
    for (final e in state.list) {
      e.dispose();
    }
    emit(CareerHighlightState([]));
  }

  @override
  Future<void> close() {
    for (final e in state.list) {
      e.dispose();
    }
    return super.close();
  }
}
