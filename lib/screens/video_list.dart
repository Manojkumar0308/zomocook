import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../bloc/video_list/video_list_cubit.dart';
import '../bloc/video_list/video_list_states.dart';
import '../components/all_txt.dart';
import '../utils/helper.dart';
import '../utils/space.dart';
import '../widgets/customText.dart';
import 'video_player_screen.dart';

class VideoHorizontalList extends StatefulWidget {
  const VideoHorizontalList({super.key});

  @override
  State<VideoHorizontalList> createState() => _VideoHorizontalListState();
}

class _VideoHorizontalListState extends State<VideoHorizontalList> {
  @override
  void initState() {
    context.read<VideoListCubit>().getVideos(context: context);
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocBuilder<VideoListCubit, VideoStates>(
      builder: (context, state) {
        // if(state is VideoInitialStates){
        //   context.read<VideoListCubit>().getVideos(context: context);
        // }
        if (state is VideoLoadingStates) {
          return Skeletonizer(
            enabled: true,
            enableSwitchAnimation: true,
            child: SizedBox(
              height: 100,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 4,
                itemBuilder: (_, __) => Container(
                  width: 160,
                  margin: const EdgeInsets.only(right: 12),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          );
        }

        if (state is VideoSuccessStates) {
          final videos = state.videoListModel.data ?? [];

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GapV(0.01),
              TwelveText(txt: 'Watch how to make first impression in interview',weight: FontWeight.w600,),
              GapV(0.01),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: videos.length,
                  itemBuilder: (context, index) {
                    final video = videos[index];

                    return GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => VideoPlayerScreen(
                              videoUrl: video.videoUrl??'',
                              title: video.title ?? '',
                            ),
                          ),
                        );
                      },
                      child: Container(
                        width: 160,
                        margin: const EdgeInsets.only(right: 12),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            Helper().youtubeThumbnail(video.videoUrl!),
                            height: 110, // 👈 thumbnail height
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          );

        }

        if (state is VideoErrorStates) {
          return SizedBox.shrink();
        }

        return const SizedBox();
      },
    );
  }
}
