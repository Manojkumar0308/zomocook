import 'job_cat_model.dart';

abstract class JobCatState {}

class JobCatInitialState extends JobCatState {}

class JobCatLoadingState extends JobCatState {}
class ChangeState extends JobCatState {}

class JobCatSuccessState extends JobCatState {
  final JobCategoryResponse jobCatResponse;

  JobCatSuccessState(this.jobCatResponse);
}

class JobCatErrorState extends JobCatState {
  final String  err;

  JobCatErrorState(this.err);
}

class JobCatExceptionState extends JobCatState {
  final String error;

  JobCatExceptionState(this.error);
}
