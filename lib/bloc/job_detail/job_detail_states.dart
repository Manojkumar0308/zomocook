import 'job_detail_model.dart';

abstract class JobDetailStates {}
class JobDetailInitialState extends JobDetailStates{}
class JobDetailLoadingState extends JobDetailStates{}
class ChangeState extends JobDetailStates{}
class JobDetailSuccessState extends JobDetailStates{
  final JobDetailModel jobDetailModel;
  JobDetailSuccessState({required this.jobDetailModel});
}
class JobDetailErrorState extends JobDetailStates{
  final String error;
  JobDetailErrorState({required this.error});

}