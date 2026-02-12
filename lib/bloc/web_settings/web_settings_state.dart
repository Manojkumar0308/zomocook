

import 'model/web_settings_model.dart';

abstract class WebSettingsState {}

class WebSettingInitialState extends WebSettingsState{}
class WebSettingLoadingState extends WebSettingsState{}
class WebSettingSuccessState extends WebSettingsState{
  final WebSettingModel webSettingModel;

  WebSettingSuccessState(this.webSettingModel);
}
class WebSettingErrorState extends WebSettingsState{
  final String error;
  WebSettingErrorState(this.error);

}