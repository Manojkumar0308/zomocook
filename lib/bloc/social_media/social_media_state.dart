import 'package:zomocook_user/bloc/social_media/social_media_model.dart';
import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import 'load_social_model.dart';

class SocialMediaState {
  final List<SocialMediaModel> list;

  SocialMediaState(this.list);
}



abstract class SocialMediaStates{}
class SocialMediaInitial extends SocialMediaStates{}
class SocialMediaLoading extends SocialMediaStates{}
class SocialMediaSuccess extends SocialMediaStates{
  final CommonResponseModel commonResponseModel;
  SocialMediaSuccess(this.commonResponseModel);
}
class SocialMediaError extends SocialMediaStates{
  final String err;

  SocialMediaError(this.err);
}
class LoadSocialLoading extends SocialMediaStates{}
class LoadSocialSuccess extends SocialMediaStates{
  final LoadSocialModel loadSocialModel;
  LoadSocialSuccess(this.loadSocialModel);
}
class LoadSocialError extends SocialMediaStates{
  final String err;

  LoadSocialError(this.err);
}



