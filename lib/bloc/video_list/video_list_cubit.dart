import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:zomocook_user/bloc/video_list/video_list_service.dart';


import 'video_list_states.dart';


class VideoListCubit extends Cubit<VideoStates>{
  VideoListCubit():super(VideoInitialStates());

  Future<void> getVideos({required BuildContext context})async {
    try{
      emit(VideoLoadingStates());
      final response = await VideoListService.fetchVideo(context: context);
      if(response!=null && response.status==true){
        emit(VideoSuccessStates(response));
      }else{
        emit(VideoErrorStates(response?.message??"Something went wrong"));
      }

    }catch(e){
      emit(VideoErrorStates(e.toString()));
    }
  }
}