

import 'model/demo_list_model.dart';

abstract class DemoListStates {}

class DemoListInitialState extends DemoListStates {}

class DemoListLoadingState extends DemoListStates {}

class DemoListSuccessState extends DemoListStates {
  final DemoListModel demoListModel;

  DemoListSuccessState({required this.demoListModel});
}

class DemoListErrorState extends DemoListStates {
  final String err;

  DemoListErrorState({required this.err});
}
