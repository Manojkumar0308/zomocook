
/// Base state class for all states
abstract class BaseState {}

/// Indicates that the data is being loaded
class LoadingState extends BaseState {}

/// Indicates that data was fetched successfully
class SuccessState extends BaseState {
  final dynamic data;
  final String? message;

  SuccessState(this.message, {this.data});
}

/// Represents an empty state when no data is available
class EmptyState extends BaseState {
  final String? message;

  EmptyState({this.message});
}

/// Used for navigation between screens
class RouteState extends BaseState {
  final Map<String, dynamic>? args;
  final String routeName;
  RouteState(this.routeName, {this.args});
}

/// Represents an error state
class ErrorState extends BaseState {
  final String message;
  final int? code;
  final bool goBack;

  ErrorState(this.message, {this.code, this.goBack = false});
}

/// Represents a sign-out state
class SignOutState extends BaseState {}
