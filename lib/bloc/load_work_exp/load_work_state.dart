import 'load_work_exp_model.dart';

abstract class WorkLoadExpState{}

class WorkLoadExpInitial extends WorkLoadExpState{}
class WorkLoadExpLoading extends WorkLoadExpState{}
class WorkLoadExpSuccess extends WorkLoadExpState{
 final WorkExperienceLoadModel workExperienceLoadModel;

  WorkLoadExpSuccess({required this.workExperienceLoadModel});
}
class WorkLoadExpError extends WorkLoadExpState{
  final String err;

  WorkLoadExpError({required this.err});
}