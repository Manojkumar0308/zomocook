import 'package:zomocook_user/bloc/reschedule/reschedule_model.dart';

abstract class RescheduleStates {}
 class RescheduleInitialStates extends RescheduleStates {}
 class RescheduleLoadingStates extends RescheduleStates {}
 class RescheduleSuccessStates extends RescheduleStates {
  final DemoRescheduleModel demoRescheduleModel;

  RescheduleSuccessStates(this.demoRescheduleModel);
 }
 class RescheduleErrorStates extends RescheduleStates {
  final String err;
  RescheduleErrorStates(this.err);
 }
