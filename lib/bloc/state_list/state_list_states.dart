import 'model/state_model.dart';

abstract class StateListState {}

class StateListInitial extends StateListState {}

class StateListLoading extends StateListState {}

class StateListLoaded extends StateListState {
  final List<StateModel> states;
  final bool isLoadingMore;

  StateListLoaded({required this.states, this.isLoadingMore = false});
}

class StateListError extends StateListState {
  final String message;

  StateListError(this.message);
}
