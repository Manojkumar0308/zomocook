import 'package:zomocook_user/bloc/demo_detail/demo_detail_model.dart';

abstract class DemoDetailStates {}
class DemoDetailInitialState extends DemoDetailStates{}
class DemoDetailLoadingState extends DemoDetailStates{}
class DemoDetailSuccessState extends DemoDetailStates{
  final DemoDetailModel demoDetailModel;

  DemoDetailSuccessState(this.demoDetailModel);
}
class DemoDetailErrorState extends DemoDetailStates{
  final String err;

  DemoDetailErrorState(this.err);

}
