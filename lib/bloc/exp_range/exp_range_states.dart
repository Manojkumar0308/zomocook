

import 'model/exp_range_model.dart';

abstract class ExperienceRangeState {}

class ExperienceRangeInitialState extends ExperienceRangeState {}

class ExperienceRangeLoadingState extends ExperienceRangeState {}

class ExperienceRangeSuccessState extends ExperienceRangeState {
  final ExperienceRangeModel experienceRangeModel;

  ExperienceRangeSuccessState(this.experienceRangeModel);
}

class ExperienceRangeErrorState extends ExperienceRangeState {
  final String err;

  ExperienceRangeErrorState(this.err);
}

