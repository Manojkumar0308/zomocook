import 'package:zomocook_user/bloc/slider/model/slider_model.dart';

import 'model/job_count_model.dart';

abstract class JobCountStates {}

class JobCountInitialStates extends JobCountStates {}

class JobCountLoadingStates extends JobCountStates {}

class JobCountSuccessStates extends JobCountStates {
  final JobCountModel jobCountModel;

  JobCountSuccessStates(this.jobCountModel);
}

class JobCountErrorStates extends JobCountStates {
  final String err;

  JobCountErrorStates(this.err);
}
class ChangeState extends JobCountStates {}