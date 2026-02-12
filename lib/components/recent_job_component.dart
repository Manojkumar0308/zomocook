import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/job_list/job_list_cubit.dart';
import 'package:zomocook_user/bloc/job_list/job_list_states.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/notification_container.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart' show AppImages;
import 'package:zomocook_user/utils/space.dart';

import '../bloc/errors/error_States.dart';
import '../bloc/errors/error_cubit.dart';
import '../widgets/common_error_view.dart';

class RecentJobComponent extends StatefulWidget {

  const RecentJobComponent({super.key,});

  @override
  State<RecentJobComponent> createState() => _RecentJobComponentState();
}

class _RecentJobComponentState extends State<RecentJobComponent> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<JobListCubit>().jobList(context,null,null,null,null,null,null,);
    });
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return SafeArea(
      child:  RefreshIndicator(
        onRefresh: () async{
          context.read<JobListCubit>().jobList(context,null,null,null,null,null,null,);
        },
        child: BlocConsumer<JobListCubit, JobListStates>(
          builder: (context,state) {
            final isLoading = state is JobListLoadingState;

            final jobList = state is JobListSuccessState
                ? state.jobListModel.data
                : List.generate(6, (_) =>null );
            final errorState = context.read<ErrorCubit>().state;

            String errorMsg = "Something went wrong";
            if (errorState is ErrorUpdated) {
              errorMsg = errorState.message;
            }
            if (state is JobListErrorState) {
              return Center(child: CommonErrorView(message: errorMsg, onRetry: () {
                context.read<JobListCubit>().jobList(context,null,null,null,null,null,null,);
              },));
            }
            return Skeletonizer(
                enableSwitchAnimation: isLoading,
                enabled: isLoading,
              child: ListView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: jobList!.length>=10?10:jobList.length,
                padding: EdgeInsets.only(bottom: height * 0.01),
                itemBuilder: (context, index) {

                  return Padding(
                    padding: EdgeInsets.only(bottom: height * 0.01),
                    child: InkWell(
                      onTap: () {
                        context.push(
                          RouteName.jobsDetails,
                          extra: {
                            'job_id': jobList[index]!.jobId,
                            'job_position_id': jobList[index]!.jobPositionId,
                          },
                        );
                      },
                      child:
                      NotificationContainer(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: SixteenText(txt: jobList[index]?.jobTitle ?? '-----'),
                                ),

                                Skeleton.shade(
                                  child: Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.015,
                                      vertical: height * 0.002,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: AppColor.lightGreen,
                                    ),
                                    child: FourteenText(
                                      txt: jobList[index]?.jobCategory??"" ,
                                      clr: AppColor.green,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            FourteenText(
                              txt: jobList[index]?.jobPosition ?? '----',
                              clr: AppColor.darkGray,
                            ),
                            GapV(0.001),
                            Row(
                              children: [
                                Image.asset(
                                  AppImages.location,
                                  height: 14,
                                  color: AppColor.greyColor,
                                ),
                                GapH(0.01),
                                Expanded(
                                  child: FourteenText(
                                    txt: "${jobList[index]?.city??'----'}, ${jobList[index]?.state ?? "----"}",
                                    clr: AppColor.greyColor,
                                  ),
                                ),

                              ],
                            ),
                            GapV(0.01),
                            Row(
                              children: [
                                Skeleton.shade(
                                  child:jobList[index]?.jobType==null || jobList[index]?.jobType==''?SizedBox.shrink(): Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.015,
                                      vertical: height * 0.002,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: AppColor.lightGreen,
                                    ),
                                    child: FourteenText(
                                      txt: jobList[index]?.jobType??'Not Mentioned',
                                      clr: AppColor.green,
                                    ),
                                  ),
                                ),

                                GapH(0.03),
                                Skeleton.shade(
                                  child:jobList[index]?.experienceRange==null || jobList[index]?.experienceRange==""? SizedBox.shrink(): Container(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: width * 0.015,
                                      vertical: height * 0.002,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      color: AppColor.lightBlue,
                                    ),
                                    child: FourteenText(
                                      txt:"${jobList[index]?.experienceRange}",
                                      clr: AppColor.appBlueClr,
                                    ),
                                  ),
                                ),
                              ],
                            ),

                            GapV(0.01),
                            GapV(0.005),
                            Row(
                              children: [
                                Expanded(
                                  child: FourteenText(
                                    txt:jobList[index]?.salaryRange==null || jobList[index]?.salaryRange==""? '₹${jobList[index]?.price}':"₹${jobList[index]?.salaryRange}",
                                    clr: AppColor.appRedClr,
                                  ),
                                ),

                                FourteenText(

                                  txt: jobList[index].toString(),
                                  clr: AppColor.greyColor,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }, listener: (context, state) {  },
        ),
      ),
    );
  }
}
