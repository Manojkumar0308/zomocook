import 'package:flutter_bloc/flutter_bloc.dart';

import 'error_States.dart';

class ErrorCubit extends Cubit<ErrorState> {
  ErrorCubit() : super(ErrorInitial());

  void setError(String message) {
    emit(ErrorUpdated(message));
  }

  void clearError() {
    emit(ErrorInitial());
  }
}
