import 'package:zomocook_user/bloc/apply_job/apply_job_model.dart';

abstract class ApplyJobStates {}
class ApplyJobInitialState extends ApplyJobStates{}
class ApplyJobLoadingState extends ApplyJobStates{}
class ApplyJobSuccessState extends ApplyJobStates{
  final ApplyJobModel applyJobModel;

  ApplyJobSuccessState(this.applyJobModel);
}
class ApplyJobErrorState extends ApplyJobStates{
  final String err;

  ApplyJobErrorState(this.err);
}
