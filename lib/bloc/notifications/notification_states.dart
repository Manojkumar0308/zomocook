import 'model/notification_model.dart';

abstract class NotificationStates {}

class NotificationInitialState extends NotificationStates {}

class NotificationLoadingState extends NotificationStates {}

class NotificationSuccessState extends NotificationStates {
  final NotificationList notificationList;

  NotificationSuccessState({required this.notificationList});
}

class NotificationErrorState extends NotificationStates {
  final String error;

  NotificationErrorState({required this.error});
}
