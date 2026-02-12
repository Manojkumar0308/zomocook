import 'job_pref_model.dart';

abstract class JobPrefStates {}
class JobPrefInitial extends JobPrefStates{}
class JobPrefLoading extends JobPrefStates{}
class JobPrefSuccess extends JobPrefStates{
  final JobProfileModel model;

  JobPrefSuccess(this.model);
}
class JobPrefError extends JobPrefStates{
  final String err;

  JobPrefError(this.err);
}