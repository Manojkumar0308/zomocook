import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/components/all_txt.dart';

import '../bloc/slider/slider_cubit.dart';
import '../bloc/slider/slider_states.dart';
import '../routes/route_name.dart';
import '../utils/app_color.dart';
import '../utils/app_images.dart';
import '../utils/space.dart';

class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  final CarouselSliderController _carouselController = CarouselSliderController();
  final List<String> sliderData = [
    AppImages.onBoard1,
    AppImages.onBoard2,
    AppImages.onBoard3,
  ];

  final List<Map<String, String>> textData = [
    {
      "title": "Discover 10k Jobs In Hotels",
      "text":
          "Find verified cook jobs in hotels, cafés, cloud kitchens, and restaurants near you.",
    },
    {
      "title": "Work as a Home Cook with Trusted Families",
      "text":
          "Daily cooking jobs in homes for breakfast, lunch, dinner, or full-day service.",
    },
    {
      "title": "Flexible Part-Time Cook / ODC Jobs",
      "text": "Choose part-time or hourly cooking jobs that fit your schedule.",
    },
  ];

  late final List<Widget> imageSliders;



  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          height: 100,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TextButton(
                  onPressed: () {
                    context.read<OnBoardCubit>().skip(
                      sliderData.length,
                    );
                    context.push(RouteName.loginPage);
                  },
                  child:  SixteenText(txt: "Skip >",weight: FontWeight.w500,),
                ),
                InkWell(
                  splashColor: AppColor.appRedClr.withOpacity(0.2),
                  customBorder: CircleBorder(),

                  onTap: () {
                    context
                        .read<OnBoardCubit>()
                        .next(sliderData.length);
                    _carouselController.nextPage();
                  },
                  child: Container(
                      decoration: BoxDecoration(shape: BoxShape.circle,border: Border.all(color: AppColor.appRedClr)),
                      child: Center(child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Icon(Icons.arrow_forward,color: AppColor.appRedClr,),
                      ))),
                ),
              ],
            ),
          ),
        ),
      ),
      body: BlocBuilder<OnBoardCubit, int>(
        builder: (context, currentIndex) {
          return Column(
            children: [

              Expanded(
                child: Container(
                  width: size.width,
                  color: AppColor.appBlueClr,
                  child: Stack(
                    alignment: Alignment.bottomCenter,
                    children: [
                      CarouselSlider(
                        carouselController: _carouselController,
                        options: CarouselOptions(
                          height: size.height*0.35,
                          viewportFraction: 1,
                          autoPlay: false,
                          onPageChanged: (index, _) {
                            context.read<OnBoardCubit>().updateIndex(index);
                          },

                        ),
                        items: sliderData.map((item) {
            return SizedBox(
              width: double.infinity,
              child: Image.asset(
                item,
                fit: BoxFit.contain, // 👈 NO CUT
              ),
            );
          }).toList(),
                      ),
                    ],
                  ),
                ),
              ),

              /// ⚪ BOTTOM CONTENT
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      GapV(0.02),

                      /// 📝 TITLE
                      TwentyText(
                        txt: textData[currentIndex]['title']!,
                        weight: FontWeight.w600,
                        align: TextAlign.center,
                      ),

                      const SizedBox(height: 12),

                      /// 📄 DESCRIPTION
                      SixteenText(
                        txt: textData[currentIndex]['text']!,
                        align: TextAlign.center,
                      ),
                      GapV(0.08),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(sliderData.length, (index) {
                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: const EdgeInsets.symmetric(horizontal: 3),
                            height: currentIndex == index ? 10 : 8,
          width: currentIndex == index ? 10 : 8,
                            decoration: BoxDecoration(
                              color: currentIndex == index
                                  ? AppColor.appBlueClr
                                  : Colors.grey.shade300,
                              shape: BoxShape.circle,
                            ),
                          );
                        }),
                      ),


                      /// ⏭ BUTTONS

                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
