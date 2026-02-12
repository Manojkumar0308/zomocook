import 'package:zomocook_user/bloc/job_type/job_type_model.dart';

abstract class JobTypeState {}

class JobTypeInitialState extends JobTypeState {}

class JobTypeLoadingState extends JobTypeState {}
class ChangeState extends JobTypeState {}

class JobTypeSuccessState extends JobTypeState {
  final JobTypeModel jobTypeResponse;

  JobTypeSuccessState(this.jobTypeResponse);
}

class JobTypeErrorState extends JobTypeState {
  final String err;

  JobTypeErrorState(this.err);
}

class JobTypeExceptionState extends JobTypeState {
  final String error;

  JobTypeExceptionState(this.error);
}
