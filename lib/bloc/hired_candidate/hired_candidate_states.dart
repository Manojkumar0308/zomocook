import 'hired_candidate_model.dart';

abstract class HiredCandidateStates {}
class HiredCandiInitial extends HiredCandidateStates{}
class HiredCandiLoading extends HiredCandidateStates{}
class HiredCandiSuccess extends HiredCandidateStates{
  final HiredCandidateModel hiredCandidateModel;
  HiredCandiSuccess(this.hiredCandidateModel);
}
class HiredCandiError extends HiredCandidateStates{
  final String err;
  HiredCandiError(this.err);
}

