

import 'salary_range_model.dart';

abstract class SalaryRangeStates {}
class SalaryRangeInitialState extends SalaryRangeStates {}
class SalaryRangeLoadingState extends SalaryRangeStates {}
class SalaryRangeSuccessState extends SalaryRangeStates{
  final SalaryRangeModel salaryRangeModel;

  SalaryRangeSuccessState(this.salaryRangeModel);
}
class SalaryRangeErrorState extends SalaryRangeStates{
  final String err;
  SalaryRangeErrorState(this.err);
}