import '../tabs_bloc/models/common_response.dart';

abstract class SaveCareerState {}

class SaveCareerInitial extends SaveCareerState {}

class SaveCareerLoading extends SaveCareerState {}

class SaveCareerSuccess extends SaveCareerState {
  final CommonResponseModel commonResponseModel;

  SaveCareerSuccess({required this.commonResponseModel});
}

class SaveCareerError extends SaveCareerState {
  final String err;

  SaveCareerError({required this.err});
}
