import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/my_application/my_application_cubit.dart';
import 'package:zomocook_user/bloc/my_application/my_application_states.dart';
import 'package:zomocook_user/bloc/remove_job/remove_job_cubit.dart';
import 'package:zomocook_user/bloc/remove_job/remove_job_states.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/card_container.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/components/notification_container.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/loading_list_page.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/widgets/confirm_dialog.dart';
import 'package:zomocook_user/widgets/customText.dart';
import '../../bloc/job_applic_status/job_application_cubit.dart';
import '../../bloc/job_applic_status/job_application_status_states.dart';
import '../../utils/helper.dart';

class MyApplication extends StatefulWidget {
  const MyApplication({super.key});

  @override
  State<MyApplication> createState() => _MyApplicationState();
}

class _MyApplicationState extends State<MyApplication> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      final cubit = context.read<MyApplicationCubit>();
      cubit.updateJobType('applied');
      cubit.setIsLoading(true);
      cubit.myApplication(context);
      context.read<JobApplicationStatusCubit>().getList(context: context);
    });
  }

  String getStatusMessage(String status, List<dynamic> masterList) {
    try {
      final match = masterList.firstWhere(
        (e) =>
            e.stage.toString().toLowerCase().trim() ==
            status.toLowerCase().trim(),
      );

      return match.message ?? '';
    } catch (e) {
      return '';
    }
  }

  /// ✅ UPDATED: API se "Demo Scheduled" status aata hai
  List<StepModel> getStepsByStatus(String status) {
    switch (status.toLowerCase()) {
      case 'applied':
        return const [
          StepModel(title: "Applied", isCompleted: true),
          StepModel(title: "Demo Scheduled"),
          StepModel(title: "Final Joining"),
        ];
      case 'demo scheduled':
        return const [
          StepModel(title: "Applied", isCompleted: true),
          StepModel(title: "Demo Scheduled", isCompleted: true),
          StepModel(title: "Final Joining"),
        ];
      case 'hired':
      case 'complete':
      case 'completed':
        return const [
          StepModel(title: "Applied", isCompleted: true),
          StepModel(title: "Demo Scheduled", isCompleted: true),
          StepModel(title: "Final Joining", isCompleted: true),
        ];
      default:
        return const [
          StepModel(title: "Applied"),
          StepModel(title: "Demo Scheduled"),
          StepModel(title: "Final Joining"),
        ];
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    final height = media.size.height;
    final width = media.size.width;

    return BlocListener<RemoveJobCubit,RemoveJobStates>(
      listener: (context,state){
        final bloc = context.read<MyApplicationCubit>();

        if (state is RemoveJobSuccess) {
          Fluttertoast.showToast(msg: 'Job removed successfully');
          bloc.myApplication(context);
        }

        if (state is RemoveJobError) {
          Fluttertoast.showToast(msg: state.err);
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFf5f5f5),
        body: BlocBuilder<MyApplicationCubit, MyApplicationStates>(
          builder: (context, state) {
            final bloc = context.read<MyApplicationCubit>();
            return Column(
              children: [
                Container(
                  margin: EdgeInsets.all(width * 0.03),
                  padding: const EdgeInsets.all(0),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(50),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      _tabButton(
                        context,
                        title: "Applied Job",
                        isSelected: bloc.jobType == 'applied',
                        onTap: () {
                          if (bloc.jobType != 'applied') {
                            bloc.updateJobType('applied');
                            bloc.myApplication(context);
                          }
                        },
                      ),
                      _tabButton(
                        context,
                        title: "Completed Job",
                        isSelected: bloc.jobType == 'hired',
                        onTap: () {
                          if (bloc.jobType != 'hired') {
                            bloc.updateJobType('hired');
                            bloc.myApplication(context);
                          }
                        },
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: bloc.isLoading
                      ? const LoadingListPage()
                      : !bloc.isLoading && bloc.applicationList.isEmpty
                      ? Center(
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
                              const SizedBox(height: 10),

                              /// 🔁 RETRY BUTTON
                              TextButton(
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                onPressed: () {
                                  bloc.myApplication(context);
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                        )
                      : RefreshIndicator(
                          onRefresh: () async {
                            await bloc.myApplication(context);
                            context.read<JobApplicationStatusCubit>().getList(
                              context: context,
                            );
                          },
                          child: ListView.builder(
                            physics: const AlwaysScrollableScrollPhysics(),
                            padding: EdgeInsets.symmetric(
                              horizontal: hrScreenPad(context),
                              vertical: height * 0.01,
                            ),
                            itemCount: bloc.applicationList.length,
                            itemBuilder: (context, index) {
                              final item = bloc.applicationList[index];
                              final steps = getStepsByStatus(item.status ?? '');

                              return Padding(
                                padding: EdgeInsets.only(bottom: height * 0.015),
                                child: CardContainer(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Expanded(
                                            child: SixteenText(
                                              txt: item.jobTitle ?? '',
                                              weight: FontWeight.w600,
                                            ),
                                          ),
                                          GapH(0.02),
                                          Skeleton.leaf(
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(
                                                horizontal: 6,
                                                vertical: 2,
                                              ),
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                color: Colors.black87,
                                              ),
                                              child: TwelveText(
                                                txt:
                                                    'Job Id- ${item.jobCode ?? 'N/A'}',
                                                clr: AppColor.white,
                                                line: 1,
                                                flow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      GapV(0.004),
                                      TwelveText(
                                        txt: item.positionName ?? '',
                                        weight: FontWeight.w600,
                                      ),
                                      (item.outletName?.isEmpty ?? true)
                                          ? const SizedBox.shrink()
                                          : GapV(0.004),
                                      (item.outletName?.isEmpty ?? true)
                                          ? const SizedBox.shrink()
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/svg/money.svg',
                                                  height: 18,
                                                ),
                                                GapH(0.01),
                                                TwelveText(
                                                  txt: "${item.outletName ?? ''}",
                                                  clr: Colors.grey,
                                                ),
                                              ],
                                            ),

                                      (item.salaryRange?.isEmpty ?? true)
                                          ? const SizedBox.shrink()
                                          : GapV(0.004),
                                      (item.salaryRange?.isEmpty ?? true)
                                          ? const SizedBox.shrink()
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/svg/money.svg',
                                                  height: 18,
                                                ),
                                                GapH(0.01),
                                                TwelveText(
                                                  txt:
                                                      "Package- ${item.salaryRange ?? ''}",
                                                  clr: Colors.grey,
                                                ),
                                              ],
                                            ),
                                      (item.price?.isEmpty ?? true)
                                          ? const SizedBox.shrink()
                                          : Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                SvgPicture.asset(
                                                  'assets/svg/money.svg',
                                                  height: 18,
                                                ),
                                                GapH(0.01),
                                                TwelveText(
                                                  txt:
                                                      "Package- INR.${item.price ?? ''}",
                                                  clr: Colors.grey,
                                                ),
                                              ],
                                            ),
                                      GapV(0.003),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.start,
                                        children: [
                                          const Icon(
                                            Icons.location_on,
                                            color: Colors.grey,
                                            size: 18,
                                          ),
                                          GapH(0.01),
                                          Expanded(
                                            child: TwelveText(
                                              txt:
                                                  '${item.cityName}, ${item.stateName}',
                                              clr: AppColor.greyColor,
                                            ),
                                          ),
                                        ],
                                      ),

                                      /// 📅 Demo Details - Show only if demo date/time exists
                                      if (item.demoDate?.isNotEmpty == true &&
                                          item.demoTime?.isNotEmpty == true)
                                        Skeleton.leaf(
                                          child: _demoDetails(context, item),
                                        ),

                                      /// Status Based List
                                      BlocBuilder<
                                        JobApplicationStatusCubit,
                                        JobApplicationStatusStates
                                      >(
                                        builder: (context, state) {
                                          if (state is JobStatusListError) {
                                            return SizedBox.shrink();
                                          }
                                          if (state is JobStatusListSuccess) {
                                            final data = state.model.data ?? [];
                                            if (data.isEmpty) {
                                              return SizedBox.shrink();
                                            }
                                            final message = getStatusMessage(
                                              item.status ?? '',
                                              data,
                                            );

                                            if (message.isEmpty)
                                              return const SizedBox.shrink();

                                            return SizedBox(
                                              width: double.infinity,
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  GapV(0.02),
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      Icon(
                                                        Icons.info_outline,
                                                        color: AppColor.appRedClr,
                                                        size: 18,
                                                      ),
                                                      const SizedBox(width: 5),
                                                      Expanded(
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets.only(
                                                                top: 2.0,
                                                              ),
                                                          child: TwelveText(
                                                            txt: message,
                                                            clr: AppColor
                                                                .blackColor,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            );
                                          }
                                          return SizedBox.shrink();
                                        },
                                      ),
                                      GapV(0.02),
                                      const SixteenText(
                                        txt: 'Application Progress:',
                                      ),
                                      GapV(0.012),

                                      Skeleton.shade(
                                        child: VerticalStepProgress(steps: steps),
                                      ),

                                      GapV(0.02),

                                      /// 🔘 Buttons
                                      Row(
                                        children: [
                                          Expanded(
                                            child: MyButton2(
                                              bgColor: AppColor.appBlueClr,
                                              name: 'View Details',
                                              click: () {
                                                context.push(
                                                  RouteName.jobsDetails,
                                                  extra: {
                                                    "job_id": item.jobId,
                                                    "job_position_id":
                                                        item.jobPositionId,
                                                    "status": item.status,
                                                  },
                                                );
                                              },
                                            ),
                                          ),

                                          if (item.isDemoAccepted
                                                  ?.toLowerCase() ==
                                              'no') ...[
                                            GapH(0.03),
                                            Expanded(
                                              child: MyButton2(
                                                bgColor: AppColor.appRedClr,
                                                name: 'Withdrawal',
                                                click: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (ctx) {
                                                      return WillPopScope(
                                                        onWillPop: () async =>
                                                            false,
                                                        child: AppConfirmDialog(
                                                          topWidget: Image.asset(
                                                            'assets/images/cloud.png',
                                                            height: 80,
                                                          ),
                                                          message:
                                                              'Are you sure you want to remove this job applied application?',
                                                          actionButton:
                                                              BlocBuilder<
                                                                RemoveJobCubit,
                                                                RemoveJobStates
                                                              >(

                                                                builder: (context, state) {
                                                                  final bool
                                                                  isLoading =
                                                                      state
                                                                          is RemoveJobLoading;
                                                                  // &&
                                                                  // state.id ==
                                                                  //     item.jobPositionTableId;
                                                                  return ElevatedButton(
                                                                    style: ElevatedButton.styleFrom(
                                                                      backgroundColor:
                                                                          AppColor
                                                                              .appRedClr,
                                                                    ),
                                                                    onPressed: () {


                                                                      // Withdraw job API call
                                                                      context
                                                                          .read<
                                                                            RemoveJobCubit
                                                                          >()
                                                                          .removeJobCubit(
                                                                            context:
                                                                                context,
                                                                            job_id: item
                                                                                .jobId
                                                                                .toString(),
                                                                            job_position_id: item
                                                                                .jobPositionId
                                                                                .toString(),
                                                                            job_position_table_id: item
                                                                                .jobPositionTableId
                                                                                .toString(),
                                                                          );
                                                                      Navigator.of(
                                                                        ctx,
                                                                      ).pop();
                                                                    },
                                                                    child:
                                                                        isLoading
                                                                        ? SizedBox(
                                                                            height:
                                                                                20,
                                                                            width:
                                                                                20,
                                                                            child: CircularProgressIndicator(
                                                                              color:
                                                                                  AppColor.white,
                                                                              strokeWidth:
                                                                                  2,
                                                                            ),
                                                                          )
                                                                        : FourteenText(
                                                                            txt:
                                                                                "Remove",
                                                                            weight:
                                                                                FontWeight.w600,
                                                                            clr: AppColor
                                                                                .white,
                                                                          ),
                                                                  );
                                                                },
                                                              ),
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _tabButton(
    BuildContext context, {
    required String title,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          decoration: BoxDecoration(
            color: isSelected ? Colors.black54 : Colors.white,
            borderRadius: BorderRadius.circular(50),
          ),
          child: Center(
            child: TwelveText(
              txt: title,
              clr: isSelected ? AppColor.white : AppColor.blackColor,
              weight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget _demoDetails(BuildContext context, item) {
    return Container(
      margin: const EdgeInsets.only(top: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColor.appBlueClr.withOpacity(0.4)),
        color: AppColor.lightBlue.withOpacity(0.1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SixteenText(txt: 'Demo Details:'),
          GapV(0.005),
          Row(
            children: [
              Image.asset(AppImages.calendar, height: 15),
              GapH(0.01),
              FourteenText(txt: Helper.textFormatDateToReadable(item.demoDate)),
              GapH(0.02),
              SvgPicture.asset('assets/svg/clock.svg', height: 16),
              GapH(0.01),
              FourteenText(txt: item.demoTime ?? ''),
            ],
          ),
        ],
      ),
    );
  }
}

/// ----------------------------
/// Step Widgets
/// ----------------------------

class StepModel {
  final String title;
  final bool isCompleted;

  const StepModel({required this.title, this.isCompleted = false});
}

class VerticalStepProgress extends StatelessWidget {
  final List<StepModel> steps;

  const VerticalStepProgress({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Circle with connecting line row
              Stack(
                alignment: Alignment.center,
                children: [
                  // Line layer (full width)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      // Left line
                      if (index > 0)
                        Expanded(
                          child: Container(
                            height: 1.5,
                            color: step.isCompleted
                                ? AppColor.green
                                : AppColor.greyColor.withOpacity(0.6),
                          ),
                        )
                      else
                        const Spacer(),

                      // Right line
                      if (!isLast)
                        Expanded(
                          child: Container(
                            height: 1.5,
                            color: steps[index + 1].isCompleted
                                ? AppColor.green
                                : AppColor.greyColor.withOpacity(0.6),
                          ),
                        )
                      else
                        const Spacer(),
                    ],
                  ),

                  // Circle on top
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: step.isCompleted ? AppColor.green : AppColor.white,
                      border: Border.all(
                        color: step.isCompleted
                            ? AppColor.green
                            : AppColor.greyColor.withOpacity(0.6),
                        width: 1,
                      ),
                      shape: BoxShape.circle,
                    ),
                    child: step.isCompleted
                        ? Image.asset(AppImages.checked, color: Colors.white)
                        : null,
                  ),
                ],
              ),

              const SizedBox(height: 8),

              // Title below circle - always black
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: TwelveText(
                  txt: step.title,
                  align: TextAlign.center,
                  line: 1,
                  flow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
