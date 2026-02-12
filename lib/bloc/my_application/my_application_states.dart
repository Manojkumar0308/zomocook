import 'model/my_application_model.dart';

abstract class MyApplicationStates {}
class MyApplicationInitialState extends MyApplicationStates{}
class MyApplicationLoadingState extends MyApplicationStates{}
class ChangeState extends MyApplicationStates{}
class MyApplicationSuccessState extends MyApplicationStates{
  final MyApplicationModel myApplicationModel;

  MyApplicationSuccessState(this.myApplicationModel);
}
class MyApplicationErrorState extends MyApplicationStates{
  final String err;
  MyApplicationErrorState(this.err);
}
