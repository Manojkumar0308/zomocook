import 'package:flutter_bloc/flutter_bloc.dart';

import '../../model/candidate_model.dart';

class CandidateCubit extends Cubit<CandidateModel?> {
  CandidateCubit() : super(null);

  void setCandidate(Map<String, dynamic> json) {
    emit(CandidateModel.fromJson(json));
  }

  void clear() {
    emit(null);
  }
}
