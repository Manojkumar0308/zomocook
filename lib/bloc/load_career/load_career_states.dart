import 'load_career_model.dart';

abstract class LoadCareerStates {}

class LoadCareerInitial extends LoadCareerStates {}

class LoadCareerLoading extends LoadCareerStates {}

class LoadCareerSuccess extends LoadCareerStates {
  final LoadCareerModel loadCareerModel;

  LoadCareerSuccess({required this.loadCareerModel});
}

class LoadCareerError extends LoadCareerStates {
  final String err;

  LoadCareerError({required this.err});
}
