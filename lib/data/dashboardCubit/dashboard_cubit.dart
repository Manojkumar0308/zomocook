import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'dashboard_state.dart';

class DashboardCubit extends Cubit<DashboardState> {
  // late PageController pageController;
  DashboardCubit() : super(DashboardState(selectedIndex: 0));

  void updateTab(int index) {
    emit(state.copyWith(selectedIndex: index));
  }
  void reset() {
    emit(DashboardState(selectedIndex: 0));
  }

}
