abstract class ErrorState {}

class ErrorInitial extends ErrorState {}

class ErrorUpdated extends ErrorState {
  final String message;
  ErrorUpdated(this.message);
}
