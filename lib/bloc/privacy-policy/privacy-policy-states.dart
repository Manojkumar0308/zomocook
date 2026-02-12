import 'model/cms_model.dart';

abstract class PrivacyPolicyState{}

class PrivacyPolicyInitialState extends PrivacyPolicyState{}
class PrivacyPolicyLoadingState extends PrivacyPolicyState{}
class PrivacyPolicySuccessState extends PrivacyPolicyState{
  final CmsModel cms;

  PrivacyPolicySuccessState(this.cms);
}
class PrivacyPolicyErrorState extends PrivacyPolicyState{
  final String err;

  PrivacyPolicyErrorState(this.err);
}