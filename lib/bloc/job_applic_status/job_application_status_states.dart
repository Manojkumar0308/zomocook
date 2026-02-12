import 'job_appli_status_model.dart';

abstract class JobApplicationStatusStates {}

class JobStatusListInitial extends JobApplicationStatusStates{}
class JobStatusListLoading extends JobApplicationStatusStates{}
class JobStatusListSuccess extends JobApplicationStatusStates{
  final JobApplicationStageModel model;
  JobStatusListSuccess(this.model);
}
class JobStatusListError extends JobApplicationStatusStates{
  final String err;
  JobStatusListError(this.err);
}


