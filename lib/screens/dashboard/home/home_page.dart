import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/base_state.dart';
import 'package:zomocook_user/bloc/hired_candidate/hired_candidate_cubit.dart';
import 'package:zomocook_user/bloc/hired_candidate/hired_candidate_states.dart';

import 'package:zomocook_user/bloc/job_count/job_count_cubit.dart';
import 'package:zomocook_user/bloc/job_count/job_count_states.dart';
import 'package:zomocook_user/bloc/login/login_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/common_card.dart';
import 'package:zomocook_user/components/notification_container.dart';
import 'package:zomocook_user/components/recent_job_component.dart';
import 'package:zomocook_user/data/dashboardCubit/dashboard_cubit.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/loading_list_page.dart';
import 'package:zomocook_user/utils/share_preference.dart';
import 'package:zomocook_user/utils/space.dart';

import '../../../bloc/demo-list/demo_list_cubit.dart';
import '../../../bloc/job_count/model/job_count_model.dart';
import '../../../bloc/job_list/job_list_cubit.dart';
import '../../../bloc/slider/slider_cubit.dart';
import '../../../bloc/video_list/video_list_cubit.dart';
import '../../../widgets/customText.dart';
import '../../video_list.dart';
import 'slider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    super.initState();
    context.read<JobCountCubit>().getJobCount(context: context);
    context.read<HiredCandidateCubit>().fetchHiredCandidate(context: context);
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final dashBloc = context.read<DashboardCubit>();

    return RefreshIndicator(
      onRefresh: () async {
        context.read<SliderCubit>().getSliderList(context: context);
        context.read<JobCountCubit>().getJobCount(context: context);
        context.read<VideoListCubit>().getVideos(context: context);
        context.read<HiredCandidateCubit>().fetchHiredCandidate(
          context: context,
        );

        context.read<JobListCubit>().jobList(
          context,
          null,
          null,
          null,
          null,
          null,
          null,
        );
      },
      child: Scaffold(
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GapV(0.02),
                _titleView(
                  'Upcoming Demo',
                  () {
                    context.push(RouteName.viewUpcomingDemoPage);
                  },
                  width,
                  height,
                  viewtxt: 'View All',
                ),
                GapV(0.01),
                Container(
                  height: height * 0.2,
                  width: double.infinity,
                  child: BannerSliderDemo(),
                ),
                GapV(0.02),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BlocBuilder<JobCountCubit, JobCountStates>(
                      builder: (context, state) {

                        if (state is JobCountLoadingStates) {
                          return Skeletonizer(
                            enabled: true,
                            enableSwitchAnimation: true,
                            child: Container(
                              height: height * 0.2,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: Colors.grey.shade200,
                              ),
                            ),
                          );
                        }
                        if (state is JobCountErrorStates) {
                          return SizedBox.shrink();
                        }
                        if (state is JobCountSuccessStates) {
                          final categories =
                              state.jobCountModel.jobCategories ?? [];

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _titleView(
                                'Find Your Job',
                                () {},
                                width,
                                height,
                                viewtxt: '',
                              ),
                              GapV(0.01),
                              SizedBox(
                                height: height * 0.25,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 5.0,
                                  ),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: CommonCard(
                                          bgColor: AppColor.tealGreen,
                                          imgWidget: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(AppImages.hotel),
                                          ),
                                          textBigWidget: CustomText(
                                            text:
                                                '${categories[0].jobsCount ?? 0}',

                                            // "jobCountData!
                                            //     .jobCategories[0]
                                            //     .jobsCount",
                                            fontWeight: FontWeight.w700,
                                            fontSize: 18,
                                          ),
                                          textSmallWidget: CustomText(
                                            text: '${categories[0].name}',
                                            // jobCountData.jobCategories[0].name
                                            //     .toString(),
                                            fontWeight: FontWeight.w500,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                width: width * 0.45,
                                                decoration: BoxDecoration(
                                                  color: AppColor.purpleLight,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10.0,
                                                        vertical: 10,
                                                      ),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Container(
                                                        height: height * 0.12,
                                                        width: width * 0.12,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: AppColor
                                                                  .white,
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                8.0,
                                                              ),
                                                          child: Image.asset(
                                                            AppImages.love,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                "${categories[1].jobsCount ?? 0}",
                                                            // jobCountData
                                                            //     .jobCategories[1]
                                                            //     .jobsCount
                                                            //     .toString(),
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 18,
                                                          ),
                                                          SizedBox(height: 2),
                                                          CustomText(
                                                            text:
                                                                "${categories[1].name ?? ""}",
                                                            // "  jobCountData
                                                            //       .jobCategories[1]
                                                            //       .name
                                                            //       .toString(),"
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                            GapV(0.01),
                                            Expanded(
                                              child: Container(
                                                width: width * 0.45,
                                                decoration: BoxDecoration(
                                                  color: AppColor.brightGreen,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 10.0,
                                                        vertical: 10,
                                                      ),
                                                  child: Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
                                                    mainAxisAlignment:
                                                        MainAxisAlignment.start,
                                                    children: [
                                                      Container(
                                                        height: height * 0.12,
                                                        width: width * 0.12,
                                                        decoration:
                                                            BoxDecoration(
                                                              shape: BoxShape
                                                                  .circle,
                                                              color: AppColor
                                                                  .white,
                                                            ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.all(
                                                                8.0,
                                                              ),
                                                          child: Image.asset(
                                                            AppImages.money,
                                                          ),
                                                        ),
                                                      ),
                                                      SizedBox(width: 8),
                                                      Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          CustomText(
                                                            text:
                                                                "${categories[2].jobsCount ?? 0}",
                                                            // jobCountData
                                                            //     .jobCategories[2]
                                                            //     .jobsCount
                                                            //     .toString(),
                                                            fontWeight:
                                                                FontWeight.w700,
                                                            fontSize: 18,
                                                          ),
                                                          SizedBox(height: 2),
                                                          CustomText(
                                                            text:
                                                                "${categories[2].name ?? ""}",
                                                            // jobCountData
                                                            //     .jobCategories[2]
                                                            //     .name
                                                            //     .toString(),
                                                            fontWeight:
                                                                FontWeight.w500,
                                                            fontSize: 10,
                                                            maxLines: 1,
                                                            overflow:
                                                                TextOverflow
                                                                    .ellipsis,
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }
                        return SizedBox.shrink();
                      },
                    ),
                  ],
                ),

                GapV(0.01),
                // UpcomingComponent(isHomePage: true,),
                _titleView('Quick Actions', () {}, width, height, viewtxt: ''),
                GapV(0.01),

                Row(
                  children: [
                    Expanded(
                      child: _quickAction(
                        onTap: () {
                          dashBloc.updateTab(1);
                          //  dashBloc.jumpTo(1);
                        },
                        icon: AppImages.bBob,
                        name: 'Browse Jobs',
                        clr: AppColor.lightRedBg,
                      ),
                    ),
                    GapH(0.02),
                    Expanded(
                      child: _quickAction(
                        onTap: () {
                          dashBloc.updateTab(2);
                          //  dashBloc.jumpTo(2);
                        },
                        icon: AppImages.myAppli,
                        name: 'My Application',
                        clr: AppColor.lightBlue,
                      ),
                    ),
                  ],
                ),

                BlocBuilder<HiredCandidateCubit, HiredCandidateStates>(
                  builder: (context, state) {
                    if (state is HiredCandiLoading) {
                      return Skeletonizer(
                        enabled: true,
                        enableSwitchAnimation: true,
                        child: Container(
                          width: double.infinity,
                          height: 135,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: Colors.grey.shade200,
                          ),
                        ),
                      );
                    }
                    if (state is HiredCandiError) {
                      return SizedBox.shrink();
                    }
                    if (state is HiredCandiSuccess) {
                      final data = state.hiredCandidateModel.data ?? [];
                      if (data.isEmpty) {
                        return SizedBox.shrink();
                      }
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GapV(0.02),
                          FourteenText(
                            txt: 'Recently Hired Candidate',
                            weight: FontWeight.w600,
                          ),
                          GapV(0.001),
                          TwelveText(
                            txt: 'See who got hired from our platform',
                          ),
                          GapV(0.01),
                          GapV(0.01),
                          SizedBox(
                            height: 135,
                            child: ListView.separated(
                              itemCount: data.length,
                              shrinkWrap: true,
                              scrollDirection: Axis.horizontal,
                              itemBuilder: (_, index) {
                                final candidates = data[index];
                                return Container(
                                  width: width * 0.3,
                                  color: AppColor.white,
                                  child: Padding(
                                    padding: const EdgeInsets.only(
                                      left: 7.0,
                                      right: 7.0,
                                      top: 10.0,
                                      bottom: 2.0,
                                    ),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.center,
                                      children: [
                                        Container(
                                          height: 50,
                                          width: 50,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: Colors.grey.shade200,
                                          ),
                                          child: ClipOval(
                                            child: CachedNetworkImage(
                                              imageUrl:
                                                  candidates.profileImage ?? "",
                                              fit: BoxFit.cover,
                                              placeholder: (context, url) =>
                                                  Skeletonizer(
                                                    enabled: true,
                                                    enableSwitchAnimation: true,
                                                    child: Container(
                                                      height: 50,
                                                      width: 50,
                                                      decoration: BoxDecoration(
                                                        shape: BoxShape.circle,
                                                        color: Colors
                                                            .grey
                                                            .shade200,
                                                      ),
                                                    ),
                                                  ),
                                              errorWidget:
                                                  (
                                                    context,
                                                    url,
                                                    error,
                                                  ) => Center(
                                                    child: Icon(
                                                      CupertinoIcons
                                                          .person_alt_circle,
                                                      size: 32,
                                                    ),
                                                  ),
                                            ),
                                          ),
                                        ),
                                        GapV(0.01),
                                        FourteenText(
                                          txt: candidates.name ?? '',
                                          weight: FontWeight.w600,
                                          line: 1,
                                          flow: TextOverflow.ellipsis,
                                        ),
                                        // CustomText(text: 'Mr.Rajesh',fontSize: 12,fontWeight: FontWeight.bold,maxLines: 1,overflow: TextOverflow.ellipsis,letterSpacing: 0.3,lineHeight: 1.5,),
                                        GapV(0.003),
                                        TenText(
                                          txt: candidates.jobPosition ?? '',
                                          weight: FontWeight.w600,
                                          line: 1,
                                          flow: TextOverflow.ellipsis,
                                        ),

                                        GapV(0.001),

                                        Expanded(
                                          child: TenText(
                                            txt:
                                                '${candidates.cityName ?? ''}, ${candidates.stateName ?? ''}',
                                            weight: FontWeight.w400,
                                            align: TextAlign.center,
                                            line: 2,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              separatorBuilder:
                                  (BuildContext context, int index) {
                                    return SizedBox(width: 5);
                                  },
                            ),
                          ),
                        ],
                      );
                    }
                    return SizedBox.shrink();
                  },
                ),

                GapV(0.01),

                VideoHorizontalList(),

                GapV(0.02),
                // _titleView(
                //   'Recent Job Openings',
                //   () {
                //     context.push(RouteName.viewRecentJobOpening);
                //   },
                //   width,
                //   height,
                //   viewtxt: '',
                // ),
                //
                // GapV(0.01),
                // RecentJobComponent(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _quickAction({
    required void Function() onTap,
    required String icon,
    required String name,
    required Color clr,
  }) {
    return Container(
      padding: EdgeInsets.all(getResponsiveFontSize(context, 0.01)),
      decoration: BoxDecoration(
        color: AppColor.white,
        borderRadius: BorderRadius.circular(4),
        boxShadow: [
          BoxShadow(
            blurRadius: 8,
            color: AppColor.fieldBgClr,
            offset: Offset(0, 0),
            spreadRadius: 2,
          ),
        ],
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(getResponsiveFontSize(context, 0.008)),
              decoration: BoxDecoration(color: clr, shape: BoxShape.circle),
              child: Image.asset(icon, height: 40),
            ),
            GapV(0.01),
            SixteenText(txt: name),
          ],
        ),
      ),
    );
  }

  Widget _titleView(
    String title,
    void Function() onTap,
    double width,
    double height, {
    required String viewtxt,
  }) {
    return Row(
      children: [
        Expanded(
          child: SixteenText(txt: title, weight: FontWeight.w600),
        ),
        InkWell(
          borderRadius: BorderRadius.circular(100),
          onTap: onTap,
          child: Container(
            padding: viewtxt.isNotEmpty
                ? EdgeInsets.symmetric(
                    horizontal: width * 0.02,
                    vertical: height * 0.003,
                  )
                : EdgeInsets.zero,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(100),
              color: viewtxt.isNotEmpty
                  ? AppColor.lightRedBg
                  : Colors.transparent,
            ),
            child: FourteenText(txt: viewtxt),
          ),
        ),
      ],
    );
  }
}
