




import 'model/video_list_model.dart';

abstract class VideoStates {}

class VideoInitialStates extends VideoStates {}

class VideoLoadingStates extends VideoStates {}

class VideoSuccessStates extends VideoStates {
  final VideoListModel videoListModel;

  VideoSuccessStates(this.videoListModel);
}

class VideoErrorStates extends VideoStates {
  final String err;

  VideoErrorStates(this.err);
}
