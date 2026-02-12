import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/save_job/save_job_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_field.dart';
import 'package:zomocook_user/components/notification_container.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/loading_list_page.dart';
import 'package:zomocook_user/utils/share_preference.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/svg_images.dart';

import '../../../bloc/job_list/job_list_cubit.dart';
import '../../../bloc/job_list/job_list_states.dart';
import '../../../bloc/job_list/model/job_list_model.dart';
import '../../../bloc/save_job/save_job_states.dart';
import '../../../utils/helper.dart';
import '../../../widgets/common_error_view.dart';
import '../../../widgets/customText.dart';
import 'job_ card.dart';

class JobsPage extends StatefulWidget {
  const JobsPage({super.key});

  @override
  State<JobsPage> createState() => _JobsPageState();
}

class _JobsPageState extends State<JobsPage> {
  final ScrollController _controller = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _searchController.text = '';
    context.read<JobListCubit>().updateJoType('recommended');
    context.read<JobListCubit>().jobList(
      context,
      null,
      null,
      null,
      null,
      null,
      null,

    );
    _controller.addListener(() {
      if (_controller.position.pixels == _controller.position.maxScrollExtent) {
        context.read<JobListCubit>().loadMoreJobs(context);
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _searchController.dispose();
    super.dispose();
  }

  List<Datum> _createDummyData() {
    return List.generate(
      6,
      (index) => Datum(
        jobId: 0,
        jobPositionId: 0,
        jobCategory: '',
        jobPosition: '',
        jobType: '',
        image: '',
        salaryRange: '',
        price: '',
        experienceRange: '',
        city: '',
        state: '',
        status: '',
        joiningType: '',
        outletName: '',
        facilityName: '',
        joiningDeadlineDate: '',
        foodPreferences: [],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocConsumer<JobListCubit, JobListStates>(
      builder: (context, state) {
        final bloc = context.read<JobListCubit>();
        // if (bloc.isLoading) {
        //   return LoadingListPage();
        // }
        return Scaffold(
          body: Column(
            children: [
              Container(
                padding: EdgeInsets.only(
                  left: hrScreenPad(context),
                  right: hrScreenPad(context),
                  bottom: height * 0.015,
                ),
                color: AppColor.appBlueClr,
                child: MyField(
                  controller: _searchController,
                  hint: 'Search Job | Indian Cook...',
                  brColor: Colors.transparent,
                  onChanged: (value) {
                    context.read<JobListCubit>().searchJobs(value);
                  },
                  fillColor: AppColor.white,
                  prefixIcon: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SvgPicture.asset(
                        SvgImages.search,
                        height: 22,
                        colorFilter: ColorFilter.mode(
                          AppColor.blackColor,
                          BlendMode.srcIn,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.only(
                  left: 5.0,
                  right: 5.0,
                  top: 15,
                  bottom: 15,
                ),
                child: Row(
                  children: [
                    Flexible(
                      child: InkWell(
                        onTap: () {
                          context.read<JobListCubit>().updateJoType(
                            'recommended',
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
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color:
                                context.watch<JobListCubit>().jobType ==
                                    'recommended'
                                ? Colors.black54
                                : Colors.grey.shade300,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                                vertical: 6,
                              ),
                              child: TwelveText(
                                txt:
                                    'Recmd(${SharePreference.getRecommendedCount})',
                                weight: FontWeight.w500,
                                clr:
                                    context.watch<JobListCubit>().jobType ==
                                        'recommended'
                                    ? AppColor.white
                                    : AppColor.blackColor,
                                line: 1,
                                flow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Flexible(
                      child: InkWell(
                        onTap: () {
                          context.read<JobListCubit>().updateJoType('all');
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
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color:
                                context.watch<JobListCubit>().jobType == 'all'
                                ? Colors.black54
                                : Colors.grey.shade300,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                                vertical: 6,
                              ),
                              child: TwelveText(
                                txt:
                                    'All Jobs(${SharePreference.getAllJobCount})',
                                weight: FontWeight.w500,
                                clr:
                                    context.watch<JobListCubit>().jobType ==
                                        'all'
                                    ? AppColor.white
                                    : AppColor.blackColor,
                                line: 1,
                                flow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 5),
                    Flexible(
                      child: InkWell(
                        onTap: () {
                          context.read<JobListCubit>().updateJoType('saved');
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
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(5),
                            color:
                                context.watch<JobListCubit>().jobType == 'saved'
                                ? Colors.black54
                                : Colors.grey.shade300,
                          ),
                          child: Center(
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4.0,
                                vertical: 6,
                              ),
                              child: TwelveText(
                                txt:
                                    'Saved Jobs(${SharePreference.getSavedJobCount})',
                                weight: FontWeight.w500,
                                clr:
                                    context.watch<JobListCubit>().jobType ==
                                        'saved'
                                    ? AppColor.white
                                    : AppColor.blackColor,
                                line: 1,
                                flow: TextOverflow.ellipsis,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              bloc.isLoading
                  ? Expanded(child: LoadingListPage())
                  : Expanded(
                      child: RefreshIndicator(
                        onRefresh: () async {
                          _searchController.clear();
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
                        child: BlocConsumer<JobListCubit, JobListStates>(
                          builder: (context, state) {
                            final isLoading = state is JobListLoadingState;
                            final bloc = context.read<JobListCubit>();
                            final jobList = state is JobListSuccessState
                                ? state.jobListModel.data!
                                : _createDummyData();
                            if (state is JobListInitialState) {
                              context.read<JobListCubit>().jobList(
                                context,
                                null,
                                null,
                                null,
                                null,
                                null,
                                null,

                              );
                            }
                            if (state is JobListSuccessState &&
                                state.jobListModel.data!.isEmpty) {
                              return Center(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Image.asset(AppImages.logo, height: 140),
                                    const SizedBox(height: 15),
                                    const Text(
                                      "No jobs found",
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    const Text(
                                      "Try changing filters or refresh",
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    const SizedBox(height: 10),

                                    /// 🔁 RETRY BUTTON
                                    TextButton(
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: Size.zero,
                                        tapTargetSize:
                                            MaterialTapTargetSize.shrinkWrap,
                                      ),
                                      onPressed: () {
                                        _searchController.clear();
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
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          CustomText(
                                            text: "Retry",
                                            color: AppColor.appRedClr,
                                            fontWeight: FontWeight.w600,
                                          ),
                                          Padding(
                                            padding: const EdgeInsets.only(
                                              top: 2.0,
                                              left: 2,
                                            ),
                                            child: Icon(
                                              Icons.refresh,
                                              color: AppColor.appRedClr,
                                              size: 16,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }
                            if (state is JobListErrorState) {
                              return Center(
                                child: CommonErrorView(
                                  message: state.err,
                                  onRetry: () {
                                    _searchController.clear();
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
                                ),
                              );
                            }

                            // 🔥 FIX: Enable skeleton only when loading
                            return Skeletonizer(
                              enabled: isLoading,
                              child: ListView.builder(
                                physics: const AlwaysScrollableScrollPhysics(),
                                controller: _controller,
                                shrinkWrap: false,
                                // 🔥 FIX: Don't add extra item when loading
                                itemCount: isLoading
                                    ? jobList.length
                                    : jobList.length + 1,
                                padding: EdgeInsets.symmetric(
                                  horizontal: hrScreenPad(context),
                                  vertical: height * 0.02,
                                ),
                                itemBuilder: (context, index) {
                                  // 🔥 FIX: Show loader only when NOT in loading state
                                  if (!isLoading && index == jobList.length) {
                                    return state is JobListSuccessState &&
                                            context
                                                .read<JobListCubit>()
                                                .isLastPage
                                        ? const SizedBox.shrink()
                                        : Center(
                                            child: Padding(
                                              padding: const EdgeInsets.all(
                                                16.0,
                                              ),
                                              child: SizedBox(
                                                height: 20,
                                                width: 20,
                                                child:
                                                    CircularProgressIndicator(
                                                      color: AppColor.appRedClr,
                                                      strokeWidth: 2,
                                                    ),
                                              ),
                                            ),
                                          );
                                  }

                                  return Padding(
                                    padding: EdgeInsets.only(
                                      bottom: index != jobList.length - 1
                                          ? height * 0.015
                                          : 0,
                                    ),
                                    child: InkWell(
                                      onTap:
                                          !isLoading &&
                                              state is JobListSuccessState
                                          ? () {
                                              context.push(
                                                RouteName.jobsDetails,
                                                extra: {
                                                  'job_id':
                                                      jobList[index].jobId,
                                                  'job_position_id':
                                                      jobList[index]
                                                          .jobPositionId,
                                                },
                                              );
                                              print(
                                                'job id and position id is ${jobList[index].jobId} ${jobList[index].jobPositionId}',
                                              );
                                            }
                                          : null,
                                      child: BlocConsumer<SaveJobCubits,SaveJobStates>(

                                        listener: (context,state) {
                                          if(state is SaveJobSuccess){
                                         final message =   state.commonResponseModel.message;
                                            Fluttertoast.showToast(msg: message??'');

                                            context.read<JobListCubit>().jobList(
                                              context,
                                              null,
                                              null,
                                              null,
                                              null,
                                              null,
                                              null,

                                            );
                                          }
                                          if(state is SaveJobError){
                                            Fluttertoast.showToast(msg: state.err);
                                          }

                                        },
                                          builder: (context,state) {
                                            return JobCard(
                                            width: width,
                                            height: height,
                                            jobImg: jobList[index].image ?? '',
                                            jobId:
                                                '${jobList[index].jobCode ?? ''}',
                                            category:
                                                jobList[index].jobCategory ?? '',
                                            tag: jobList[index].status ?? '',
                                            title: jobList[index].jobPosition ?? '',
                                            isUrgent:
                                                jobList[index].joiningType ?? '',
                                            salary:
                                                (jobList[index].jobCategory
                                                        ?.toLowerCase() ==
                                                    "hotel job")
                                                ? 'Package-INR.${jobList[index].salaryRange ?? ''}'
                                                : "Package-INR.${jobList[index].price ?? 'N/A'}",
                                            company:
                                                (jobList[index].jobCategory
                                                        ?.toLowerCase() ==
                                                    "hotel job")
                                                ? jobList[index].outletName ?? ''
                                                : Helper.joinWithPlus(
                                                    jobList[index]
                                                            .foodPreferences ??
                                                        [],
                                                  ),
                                            address:
                                                "${jobList[index].city ?? ''}, ${jobList[index].state ?? ''}",
                                            experience:
                                                (jobList[index].jobCategory
                                                        ?.toLowerCase() ==
                                                    "hotel job")
                                                ? jobList[index].experienceRange ??
                                                      ''
                                                : 'Upto ${jobList[index].noOfVacancy ?? 0} Vacancy',
                                            benefits:
                                                (jobList[index].jobCategory
                                                        ?.toLowerCase() ==
                                                    "daily pay job")
                                                ?context.read<JobListCubit>().formatToDDMMYYYY( jobList[index]
                                                    .joiningDeadlineDate)

                                                : jobList[index].facilityName ?? '',
                                            postedAgo:context.read<JobListCubit>().getPostedTimeAgo(jobList[index].createdAt
                                                .toString()) ,
                                            onBookmarkTap: () {
                                              context
                                                  .read<SaveJobCubits>()
                                                  .saveJobCubit(
                                                    context: context,
                                                    id: jobList[index].id
                                                        .toString(),
                                                  );
                                            },
                                            child: jobList[index].isJobSaved == true
                                                ? Icon(
                                                    Icons.bookmark,
                                                    color: AppColor.appRedClr,
                                                  )
                                                : Icon(
                                                    Icons.bookmark_border_outlined,
                                                  ),
                                          );
                                        }
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          listener: (context, state) {},
                        ),
                      ),
                    ),
            ],
          ),
        );
      },
      listener: (BuildContext context, JobListStates state) {},
    );
  }
}
