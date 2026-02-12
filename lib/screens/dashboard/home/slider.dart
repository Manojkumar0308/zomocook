import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../bloc/slider/model/slider_model.dart';
import '../../../bloc/slider/slider_cubit.dart';
import '../../../bloc/slider/slider_states.dart';
import '../../../utils/app_color.dart';

class BannerSliderDemo extends StatelessWidget {
  const BannerSliderDemo({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return BlocConsumer<SliderCubit, SliderStates>(
      builder: (context, state) {
        if (state is SliderInitialStates) {
          context.read<SliderCubit>().getSliderList(context: context);
        }
        if(state is SliderLoadingStates){
          return Skeletonizer(
            enabled: true,
            enableSwitchAnimation: true,
            child: Container(
              height: size.height * 0.2,
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200, // IMPORTANT
                borderRadius: BorderRadius.circular(5),
              ),
            ),
          );

        }
        if (state is SliderErrorStates) {
          return SizedBox.shrink();
        }
        if (state is SliderSuccessStates) {
          List<SliderData> sliderData = state.sliderListModel.data ?? [];
          if (sliderData.isEmpty) {
            return SizedBox.shrink();
          }

          final List<Widget> imageSliders = sliderData
              .map(
                (item) => Container(
              width: double.infinity,
              margin: EdgeInsets.all(5.0),
              child: ClipRRect(
                borderRadius: BorderRadius.all(Radius.circular(5.0)),
                child: CachedNetworkImage(
                  imageUrl: item.image ?? '',
                  fit: BoxFit.cover,
                  placeholder: (_, url) => Skeletonizer(
                    enabled: true,
                    enableSwitchAnimation: true,
                    child: Container(
                      width: double.infinity,

                      height: size.height * 0.2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  errorWidget: (context, url, error) => SizedBox.shrink(),
                ),
              ),
            ),
          )
              .toList();

          return SizedBox(
            height: size.height * 0.28,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(
                  width: double.infinity,
                  height: size.height * 0.18,
                  child: CarouselSlider(
                    options: CarouselOptions(
                      // aspectRatio: 1.0,
                      viewportFraction: 1.0,
                      // enlargeCenterPage: true,
                      scrollDirection: Axis.horizontal,
                      autoPlay: true,
                      onPageChanged: (index, reason) {
                        context.read<SliderCubit>().updateCurrentIndex(index);
                      },
                    ),
                    items: imageSliders,
                  ),
                ),
                SizedBox(height: 5,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(sliderData.length, (index) {
                    final cubit = context.read<SliderCubit>();
                    return AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 8,
                      width:  8,
                      decoration: BoxDecoration(
                        color: cubit.currentIndex == index
                            ? AppColor.appBlueClr
                            : Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    );
                  }),
                ),
              ],
            ),
          );
        }
        return SizedBox.shrink();
      },
      listener: (BuildContext context, SliderStates state) {
        if (state is SliderErrorStates) {
          Fluttertoast.showToast(msg: state.err);
        }
      },
    );
  }
}