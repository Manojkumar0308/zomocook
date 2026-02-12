abstract class CompleteProfileStates {}

class CompleteProfileInitialState extends CompleteProfileStates {}

class CompleteProfileLoadingState extends CompleteProfileStates {}

class CompleteProfileSuccessState extends CompleteProfileStates {
  final Map<String, dynamic> completeProfileResp;

  CompleteProfileSuccessState({required this.completeProfileResp});
}

class CompleteProfileErrorState extends CompleteProfileStates {
  final String err;

  CompleteProfileErrorState({required this.err});
}
