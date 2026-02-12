import 'job_pos_model.dart';

abstract class JobPositionStates {}
class JobPositionInitialState extends JobPositionStates {}
class JobPositionLoadingState extends JobPositionStates {}
class JobPositionSuccessState extends JobPositionStates{
  final JobPositionModel jobPositionModel;

  JobPositionSuccessState(this.jobPositionModel);
}
class JobPositionErrorState extends JobPositionStates{
  final String err;
  JobPositionErrorState(this.err);
}