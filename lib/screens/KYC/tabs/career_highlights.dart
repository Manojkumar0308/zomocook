import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/load_career/load_career_states.dart';
import 'package:zomocook_user/bloc/save_career_highlight/save_career_cubit.dart';

import '../../../bloc/career_highlight/career_highLightCubit.dart';
import '../../../bloc/career_highlight/career_highlight_state.dart';
import '../../../bloc/choose_me/choose_me_cubit.dart';
import '../../../bloc/choose_me/choose_me_state.dart';
import '../../../bloc/load_career/load_career_cubit.dart';
import '../../../bloc/save_career_highlight/save_career_state.dart';
import '../../../components/all_txt.dart';
import '../../../components/border_line_fields.dart';
import '../../../utils/app_color.dart';
import '../../../utils/space.dart';

class CareerHighlights extends StatefulWidget {
  const CareerHighlights({super.key});

  @override
  State<CareerHighlights> createState() => _CareerHighlightsState();
}

class _CareerHighlightsState extends State<CareerHighlights> {
  TextEditingController aboutMeController = TextEditingController();
  bool _hasPrefilled = false;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    // Load data in initState
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<LoadCareerCubit>().fetchCareer(
        context: context,
        tab: 'career',
      );
    });
  }

  void prefillCareerData(dynamic data) {
    if (data == null || _hasPrefilled) return;

    // Use postFrameCallback to ensure UI is built before prefilling
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final careerCubit = context.read<CareerHighLightCubit>();
      final chooseCubit = context.read<ChooseMeCubit>();

      /// ABOUT ME
      aboutMeController.text = data.aboutMe ?? '';

      /// CAREER HIGHLIGHTS
      final highlights = data.careerHighlights ?? [];
      if (highlights.isNotEmpty) {
        careerCubit.clearAll();

        for (final item in highlights) {
          careerCubit.addSection();
          final index = careerCubit.state.list.length - 1;
          careerCubit.state.list[index].careerHighlightController.text =
              item.title ?? '';
        }
      }

      /// WHY CHOOSE ME
      final chooseList = data.whyChooseMe ?? [];
      if (chooseList.isNotEmpty) {
        chooseCubit.clearAll();

        for (final item in chooseList) {
          chooseCubit.addSection();
          final index = chooseCubit.state.list.length - 1;
          chooseCubit.state.list[index].chooseMeController.text =
              item.title ?? '';
        }
      }

      _hasPrefilled = true;
      _isLoading = false;
    });
  }

  Widget _buildLoadingSkeleton() {
    return Column(
      children: List.generate(
        10,
            (index) => Skeletonizer(
          enabled: true,
          enableSwitchAnimation: true,
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 4, horizontal: 10),
            height: 45,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: Colors.grey.shade200,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return BlocListener<LoadCareerCubit, LoadCareerStates>(
      listener: (context, state) {
        if (state is LoadCareerError) {
          Fluttertoast.showToast(msg: state.err);
          _isLoading = false;
        }
        if (state is LoadCareerSuccess && !_hasPrefilled) {
          prefillCareerData(state.loadCareerModel.data);
        }
      },
      child: Scaffold(
        body: SingleChildScrollView(
          physics: BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // About Me Section - Static
              BorderTextFields(
                size: size,
                fieldTitle: 'About Me',
                hint: 'Tell us about yourself',
                keyboardType: TextInputType.multiline,
                minLines: 1,
                maxLength: 500,
                maxLines: 10,
                controller: aboutMeController,
              ),
              GapV(0.02),

              // Career Highlights Section - Dynamic
              _buildCareerHighlightsSection(size),
              GapV(0.02),

              // Why Choose Me Section - Dynamic
              _buildWhyChooseMeSection(size),
              GapV(0.02),
            ],
          ),
        ),
        bottomNavigationBar: SafeArea(
          child: BlocConsumer<SaveCareerCubit, SaveCareerState>(
            builder: (context, state) {
              final bool isLoading = state is SaveCareerLoading;
              return InkWell(
                onTap: () {
                  final careerCubit = context.read<CareerHighLightCubit>();
                  final chooseCubit = context.read<ChooseMeCubit>();
                  final aboutMe = aboutMeController.text.trim();
                  final careerHighlights = careerCubit.state.list
                      .map((e) => e.careerHighlightController.text.trim())
                      .where((text) => text.isNotEmpty)
                      .toList();

                  // Why choose me list
                  final whyChooseMe = chooseCubit.state.list
                      .map((e) => e.chooseMeController.text.trim())
                      .where((text) => text.isNotEmpty)
                      .toList();

                  // Validation
                  if (aboutMe.isEmpty) {
                    Fluttertoast.showToast(msg: "Please enter About Me");
                    return;
                  }

                  if (careerHighlights.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "Please add at least one Career Highlight",
                    );
                    return;
                  }

                  if (whyChooseMe.isEmpty) {
                    Fluttertoast.showToast(
                      msg: "Please add at least one Why Choose Me",
                    );
                    return;
                  }
                  context.read<SaveCareerCubit>().saveCareerCubit(
                    context: context,
                    tab: 'career',
                    aboutMe: aboutMe,
                    career_highlights: careerHighlights,
                    why_choose_me: whyChooseMe,
                  );
                },
                child: Container(
                  width: size.width,
                  height: size.height * 0.065,
                  decoration: BoxDecoration(
                    color: AppColor.appRedClr,
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Center(
                    child: isLoading
                        ? SizedBox(
                      height: 20,
                      width: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: AppColor.white,
                      ),
                    )
                        : SixteenText(
                      txt: 'Next',
                      clr: AppColor.white,
                      weight: FontWeight.w600,
                    ),
                  ),
                ),
              );
            },
            listener: (BuildContext context, SaveCareerState state) {
              if (state is SaveCareerError) {
                Fluttertoast.showToast(msg: state.err);
              }
              if (state is SaveCareerSuccess) {
                Fluttertoast.showToast(msg: "Career details saved successfully");
                // Reload fresh data after successful save
                context.read<LoadCareerCubit>().fetchCareer(
                  context: context,
                  tab: 'career',
                );
                // Reset prefilled flag to allow new data to be loaded
                _hasPrefilled = false;
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _buildCareerHighlightsSection(Size size) {
    return BlocBuilder<CareerHighLightCubit, CareerHighlightState>(
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TwelveText(
                  txt: 'Career Highlight',
                  weight: FontWeight.w600,
                ),
                InkWell(
                  splashColor: AppColor.appRedClr.withOpacity(0.5),
                  radius: 15,
                  onTap: () => context.read<CareerHighLightCubit>().addSection(),
                  child: Icon(
                    Icons.add_circle,
                    color: AppColor.appRedClr,
                  ),
                ),
              ],
            ),
            Column(
              children: List.generate(state.list.length, (index) {
                final item = state.list[index];

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: BorderTextFields(
                            size: size,
                            fieldTitle: '',
                            hint: 'Enter highlights',
                            controller: item.careerHighlightController,
                          ),
                        ),
                        SizedBox(width: 10),
                        if (index != 0)
                          Padding(
                            padding: const EdgeInsets.only(top: 25.0),
                            child: InkWell(
                              splashColor: AppColor.appRedClr.withOpacity(0.5),
                              radius: 15,
                              onTap: () => context
                                  .read<CareerHighLightCubit>()
                                  .removeSection(index),
                              child: Container(
                                width: size.width * 0.10,
                                height: size.height * 0.055,
                                decoration: BoxDecoration(
                                  color: AppColor.appRedClr,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Icon(
                                  Icons.remove,
                                  color: AppColor.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    GapV(0.01),
                  ],
                );
              }),
            ),
          ],
        );
      },
    );
  }

  Widget _buildWhyChooseMeSection(Size size) {
    return BlocBuilder<ChooseMeCubit, ChooseMeState>(
      builder: (context, state) {
        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                TwelveText(
                  txt: 'Why Choose Me',
                  weight: FontWeight.w600,
                ),
                InkWell(
                  splashColor: AppColor.appRedClr.withOpacity(0.5),
                  radius: 15,
                  onTap: () => context.read<ChooseMeCubit>().addSection(),
                  child: Icon(
                    Icons.add_circle,
                    color: AppColor.appRedClr,
                  ),
                ),
              ],
            ),
            Column(
              children: List.generate(state.list.length, (index) {
                final item = state.list[index];

                return Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: BorderTextFields(
                            size: size,
                            fieldTitle: '',
                            hint: 'Enter reasons',
                            controller: item.chooseMeController,
                          ),
                        ),
                        SizedBox(width: 10),
                        if (index != 0)
                          Padding(
                            padding: const EdgeInsets.only(top: 25.0),
                            child: InkWell(
                              splashColor: AppColor.appRedClr.withOpacity(0.5),
                              radius: 15,
                              onTap: () => context
                                  .read<ChooseMeCubit>()
                                  .removeSection(index),
                              child: Container(
                                width: size.width * 0.10,
                                height: size.height * 0.055,
                                decoration: BoxDecoration(
                                  color: AppColor.appRedClr,
                                  borderRadius: BorderRadius.circular(5),
                                ),
                                child: Icon(
                                  Icons.remove,
                                  color: AppColor.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                    GapV(0.01),
                  ],
                );
              }),
            ),
          ],
        );
      },
    );
  }
}