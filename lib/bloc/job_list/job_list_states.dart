import 'model/job_list_model.dart';

abstract class JobListStates {}

class JobListInitialState extends JobListStates {}

class JobListLoadingState extends JobListStates {}
class ChangeState extends JobListStates {}

class JobListSuccessState extends JobListStates {
  final JobListModel jobListModel;
  final bool isLoadMore;


  JobListSuccessState({required this.jobListModel,this.isLoadMore=false,});
}

class JobListErrorState extends JobListStates {
  final String err;

  JobListErrorState({required this.err});
}
