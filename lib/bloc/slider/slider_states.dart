import 'package:zomocook_user/bloc/slider/model/slider_model.dart';

abstract class SliderStates {}

class SliderInitialStates extends SliderStates {}

class SliderLoadingStates extends SliderStates {}

class SliderSuccessStates extends SliderStates {
  final SliderListModel sliderListModel;

  SliderSuccessStates(this.sliderListModel);
}

class SliderErrorStates extends SliderStates {
  final String err;

  SliderErrorStates(this.err);
}
