import 'package:zomocook_user/bloc/tabs_bloc/models/common_response.dart';

import 'del_reason_Pmodel.dart';

abstract class DelReasonStates {}
class DelReasonInitial extends DelReasonStates {}
class DelReasonLoading extends DelReasonStates {}
class DelReasonSuccess extends DelReasonStates {
  final DelReasonModel delReasonModel;

  DelReasonSuccess(this.delReasonModel);
}
class DelReasonError extends DelReasonStates {
  final String err;

  DelReasonError(this.err);
}


abstract class DeleteAccountStates{}
class DelAccountInitial extends DeleteAccountStates {}
class DelAccountLoading extends DeleteAccountStates {}
class DelAccountSuccess extends DeleteAccountStates {
  final CommonResponseModel commonResponseModel;

  DelAccountSuccess(this.commonResponseModel);
}
class DelAccountError extends DeleteAccountStates {
  final String err;

  DelAccountError(this.err);
}