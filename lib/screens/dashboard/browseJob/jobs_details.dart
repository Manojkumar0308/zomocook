import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/widgets/common_error_view.dart';
import 'package:zomocook_user/widgets/loader_widget.dart';

import '../../../bloc/apply_job/apply_job_cubit.dart';
import '../../../bloc/apply_job/apply_job_states.dart';
import '../../../bloc/errors/error_States.dart';
import '../../../bloc/errors/error_cubit.dart';
import '../../../bloc/job_detail/job_detail_cubit.dart';
import '../../../bloc/job_detail/job_detail_states.dart';
import 'package:flutter_html/flutter_html.dart';

import '../../../utils/utils.dart';
import '../../../widgets/confirm_dialog.dart';

class JobsDetails extends StatefulWidget {
  const JobsDetails({super.key, required this.jobData});
  final Map<String,dynamic> jobData;

  @override
  State<JobsDetails> createState() => _JobsDetailsState();
}

class _JobsDetailsState extends State<JobsDetails> {

  @override
  void initState() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadJobDetail();
    });
    super.initState();
  }

  void _loadJobDetail() {
    final cubit = context.read<JobDetailCubit>();
    cubit.resetState();
    cubit.updateJobStatus(widget.jobData['status'].toString());
    cubit.jobDetail(
      context: context,
      jobId: widget.jobData['job_id'].toString(),
      jobPosId: widget.jobData['job_position_id'].toString(),
    );
  }

  @override
  void didUpdateWidget(covariant JobsDetails oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.jobData != widget.jobData) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _loadJobDetail();
      });
    }
  }

  // Beautiful Success Dialog
  void _showSuccessDialog(String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return WillPopScope(
          onWillPop: () async => false,
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Close Icon at top right
                  Align(
                    alignment: Alignment.topRight,
                    child: IconButton(
                      icon: Icon(Icons.close, color: AppColor.darkGray),
                      onPressed: () {
                        Navigator.of(dialogContext).pop(); // Close success dialog
                        _loadJobDetail(); // Refresh job details
                      },
                      padding: EdgeInsets.zero,
                      constraints: const BoxConstraints(),
                    ),
                  ),

                  // Success Icon
                  Container(
                    height: 80,
                    width: 80,
                    decoration: BoxDecoration(
                      color: Colors.green.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 60,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Success Title
                  SixteenText(
                    txt: 'Success!',
                    weight: FontWeight.bold,
                    clr: Colors.green,
                  ),

                  const SizedBox(height: 12),

                  // Success Message
                  FourteenText(
                    txt: message,
                    clr: AppColor.darkGray,
                    align: TextAlign.center,
                  ),

                  const SizedBox(height: 24),

                  // Close Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () {
                        Navigator.of(dialogContext).pop(); // Close success dialog
                        _loadJobDetail(); // Refresh job details
                      },
                      child: FourteenText(
                        txt: 'Close',
                        clr: AppColor.white,
                        weight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }




  final GlobalKey<NavigatorState> _dialogNavigatorKey = GlobalKey<NavigatorState>();

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      onRefresh: ()async{
        await context.read<JobDetailCubit>().jobDetail(
            context: context,
            jobId: widget.jobData['job_id'].toString(),
            jobPosId: widget.jobData['job_position_id'].toString()
        );
      },
      child: BlocBuilder<JobDetailCubit, JobDetailStates>(
          builder: (context,state) {
final bool isLoading = state is JobDetailLoadingState;
            final bloc = context.read<JobDetailCubit>();
            final job = state is JobDetailSuccessState ? state.jobDetailModel.data : null;
            return Scaffold(
              appBar: MyAppBar(txt: 'Job Details', centerTitle: true,),
              body: BlocBuilder<JobDetailCubit, JobDetailStates>(
                  builder: (context,state) {

                    final job = state is JobDetailSuccessState ? state.jobDetailModel.data : null;

                    final errorState = context.read<ErrorCubit>().state;

                    String errorMsg = "Something went wrong";
                    if (errorState is ErrorUpdated) {
                      errorMsg = errorState.message;
                    }

                    if(state is JobDetailErrorState){
                      return SizedBox(
                        height: MediaQuery.of(context).size.height*0.8,
                        child: Center(
                          child: CommonErrorView(
                              message: errorMsg,
                              onRetry: (){
                                context.read<JobDetailCubit>().jobDetail(
                                    context: context,
                                    jobId: widget.jobData['job_id'].toString(),
                                    jobPosId: widget.jobData['job_position_id'].toString()
                                );
                              }
                          ),
                        ),
                      );
                    }

                    return SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: Skeletonizer(
                        enabled: isLoading,
                        enableSwitchAnimation: true,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Header Card
                            Container(
                              margin: EdgeInsets.only(top: height * 0.015),
                              padding: EdgeInsets.symmetric(
                                horizontal: hrScreenPad(context),
                                vertical: height * 0.015,
                              ),
                              decoration: BoxDecoration(color: AppColor.white),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        height: 50,
                                        width: 50,
                                        decoration: BoxDecoration(
                                          color: AppColor.lightRedBg,
                                          borderRadius: BorderRadius.circular(
                                            getResponsiveFontSize(context, 0.01),
                                          ),
                                        ),
                                        child:
                                        ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            getResponsiveFontSize(context, 0.01),
                                          ),
                                          child: GestureDetector(
                                            onTap: (){
                                              openImageInBrowser(job?.image ?? '');
                                            },
                                            child: CachedNetworkImage(
                                              imageUrl: job?.image ?? '',
                                              fit: BoxFit.cover,
                                              errorWidget: (context, url, error) =>
                                                  Padding(
                                                    padding: const EdgeInsets.all(4.0),
                                                    child: Image.asset(
                                                      AppImages.logo,
                                                      height: 35,
                                                      width: 35,
                                                    ),
                                                  ),
                                              placeholder: (context, url) =>
                                                  Skeletonizer(
                                                    enabled: true,
                                                    enableSwitchAnimation: true,
                                                    child: Container(
                                                      height: 30,
                                                      width: 30,
                                                      decoration: BoxDecoration(
                                                        borderRadius:
                                                        BorderRadius.circular(5),
                                                        color: Colors.grey.shade200,
                                                      ),
                                                    ),
                                                  ),
                                            ),
                                          ),
                                        ),
                                      ),
                                      GapH(0.04),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            SixteenText(txt: job?.jobPosition ?? '----'),
                                            SixteenText(
                                              txt: job?.jobTitle ?? '----',
                                              clr: AppColor.darkGray,
                                            ),
                                            Row(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              mainAxisAlignment: MainAxisAlignment.start,
                                              children: [
                                                Padding(
                                                  padding: const EdgeInsets.only(top:3.0),
                                                  child: Image.asset(
                                                    AppImages.location,
                                                    height: 14,
                                                    color: AppColor.greyColor,
                                                  ),
                                                ),
                                                GapH(0.01),
                                                Expanded(
                                                  child: FourteenText(
                                                    txt: '${job?.city ?? ''}, ${job?.state ?? ''}',
                                                    clr: AppColor.greyColor,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  Padding(
                                    padding: EdgeInsets.symmetric(vertical: height * 0.02),
                                    child: Divider(
                                      thickness: 1,
                                      height: 1,
                                      color: AppColor.greyColor.withValues(alpha: 0.2),
                                    ),
                                  ),

                                  // Dynamic Info Rows
                                  _buildDynamicInfoSection(job, height),
                                ],
                              ),
                            ),

                            // Job Description
                            if (job?.overview != null && job!.overview.isNotEmpty)
                              Container(
                                margin: EdgeInsets.only(top: height * 0.015),
                                padding: EdgeInsets.symmetric(
                                  horizontal: hrScreenPad(context),
                                  vertical: height * 0.015,
                                ),
                                decoration: BoxDecoration(color: AppColor.white),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SixteenText(txt: 'Job Description'),
                                    GapV(0.01),
                                    Html(
                                      data: job.overview.isNotEmpty ? job.overview : "<p>N/A</p>",
                                    )
                                  ],
                                ),
                              ),

                            // Key Responsibilities
                            if (job?.responsibilities != null && job!.responsibilities.isNotEmpty)
                              Container(
                                margin: EdgeInsets.only(top: height * 0.015),
                                padding: EdgeInsets.symmetric(
                                  horizontal: hrScreenPad(context),
                                  vertical: height * 0.015,
                                ),
                                decoration: BoxDecoration(color: AppColor.white),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SixteenText(txt: 'Key Responsibilities'),
                                    GapV(0.01),
                                    renderHtmlContent(job.responsibilities, AppColor.green),
                                  ],
                                ),
                              ),

                            // Requirements
                            if (job?.requirements != null && job!.requirements.isNotEmpty)
                              Container(
                                margin: EdgeInsets.only(top: height * 0.015),
                                padding: EdgeInsets.symmetric(
                                  horizontal: hrScreenPad(context),
                                  vertical: height * 0.015,
                                ),
                                decoration: BoxDecoration(color: AppColor.white),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SixteenText(txt: 'Requirements'),
                                    GapV(0.01),
                                    renderHtmlContent(job.requirements, AppColor.appRedClr),
                                  ],
                                ),
                              ),

                            // Benefits
                            if (job?.benefits != null && job!.benefits.isNotEmpty)
                              Container(
                                margin: EdgeInsets.only(top: height * 0.015),
                                padding: EdgeInsets.symmetric(
                                  horizontal: hrScreenPad(context),
                                  vertical: height * 0.015,
                                ),
                                decoration: BoxDecoration(color: AppColor.white),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    SixteenText(txt: 'Benefits'),
                                    GapV(0.01),
                                    renderHtmlContent(job.benefits, AppColor.appBlueClr),
                                  ],
                                ),
                              ),

                            // Additional sections if data exists
                            if (job?.menuDetails != null && job!.menuDetails.isNotEmpty)
                              _buildTextSection('Menu Details', job.menuDetails, height),

                            if (job?.mealPreferences != null && job!.mealPreferences.isNotEmpty)
                              _buildListSection('Meal Preferences', job.mealPreferences, height),

                            if (job?.foodPreferences != null && job!.foodPreferences.isNotEmpty)
                              _buildListSection('Food Preferences', job.foodPreferences, height),

                            if (job?.benefitList != null && job!.benefitList.isNotEmpty)
                              _buildListSection('Benefits Offered', job.benefitList, height),

                            GapV(0.01),
                          ],
                        ),
                      ),
                    );
                  }
              ),
              bottomNavigationBar: SafeArea(
                child: Padding(
                  padding: EdgeInsets.only(
                    left: hrScreenPad(context),
                    right: hrScreenPad(context),
                    bottom: height * 0.01,
                  ),
                  child: BlocConsumer<ApplyJobCubit, ApplyJobStates>(
                    listener: (context, state) {
                      if (state is ApplyJobSuccessState) {
                        // Refresh job details after success
                        Future.delayed(Duration(milliseconds: 500), () {
                          _loadJobDetail();
                        });
                      }
                    },
                    builder: (context, applyState) {
                      final bool isLoading = applyState is ApplyJobLoadingState;

                      return ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColor.appRedClr,
                          padding: EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: isLoading
                            ? null
                            : () {
                          if (job == null) {
                            Fluttertoast.showToast(msg: "Job details not loaded yet");
                            return;
                          }


                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (ctx) {
                              return WillPopScope(
                                onWillPop: () async => false,
                                child: AppConfirmDialog(
                                  topWidget: Icon(
                                    CupertinoIcons.question_circle,
                                    size: 50,
                                    color: AppColor.appBlueClr,
                                  ),
                                  message: "Are you sure you want to apply for this job?",
                                  actionButton:
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: AppColor.appRedClr,
                                    ),
                                    onPressed: () {
                                      Navigator.of(ctx).pop(); // Close confirmation dialog

                                      // Apply job API call
                                      context.read<ApplyJobCubit>().applyJob(
                                        context: context,
                                        jobId: job.jobId.toString(),
                                        jobTypeId: job.jobTypeId.toString(),
                                        jobCatId: job.jobCategoryId.toString(),
                                        jobPosId: job.jobPositionId.toString(),
                                        jobPosTableId: job.jobPositionTableId.toString(),
                                      );
                                    },
                                    child: FourteenText(
                                      txt: "Apply",
                                      weight: FontWeight.w600,
                                      clr: AppColor.white,
                                    ),
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: isLoading
                            ? Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 20,
                              width: 20,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 10),
                            FourteenText(
                              txt: 'Applying...',
                              weight: FontWeight.w600,
                              clr: Colors.white,
                            ),
                          ],
                        )
                            : FourteenText(
                          txt: 'Apply Now',
                          weight: FontWeight.w600,
                          clr: Colors.white,
                        ),
                      );
                    },
                  ),
                ),
              ),
            );
          }
      ),
    );
  }

  // Dynamic info section builder
  Widget _buildDynamicInfoSection(dynamic job, double height) {
    if (job == null) return const SizedBox.shrink();

    List<Widget> rows = [];

    // Row 1: Salary & Experience
    List<Widget> row1Items = [];

    final salary = job.salaryRange != null && job.salaryRange!.isNotEmpty
        ? job.salaryRange
        : (job.price != null && job.price!.isNotEmpty ? '₹${job.price}' : null);

    if (salary != null) {
      row1Items.add(
        Expanded(
          child: _rowTxt(
            icon: AppImages.ruppe,
            title: 'Salary',
            desc: salary!,
          ),
        ),
      );
    }

    final experience = job.experienceRange != null && job.experienceRange!.isNotEmpty
        ? '${job.experienceRange} yrs'
        : null;

    if (experience != null) {
      row1Items.add(
        Expanded(
          child: Align(
            alignment: row1Items.isEmpty ? Alignment.centerLeft : Alignment.center,
            child: _rowTxt(
              icon: AppImages.expe,
              title: 'Experience',
              desc: experience,
            ),
          ),
        ),
      );
    }

    if (row1Items.isNotEmpty) {
      rows.add(Row(children: row1Items));
      rows.add(GapV(0.03));
    }

    // Row 2: Shift & Openings
    List<Widget> row2Items = [];

    final shift = job.jobType != null && job.jobType!.isNotEmpty ? job.jobType : null;

    if (shift != null) {
      row2Items.add(
        Expanded(
          child: _rowTxt(
            icon: AppImages.clock,
            title: 'Shift',
            desc: shift!,
          ),
        ),
      );
    }

    final openings = (job.noOfVacancy != null && job.noOfVacancy! > 0)
        ? job.noOfVacancy.toString()
        : null;

    if (openings != null) {
      row2Items.add(
        Expanded(
          child: Align(
            alignment: row2Items.isEmpty ? Alignment.centerLeft : Alignment.center,
            child: _rowTxt(
              icon: AppImages.jobOpen,
              title: 'Openings',
              desc: openings,
            ),
          ),
        ),
      );
    }

    if (row2Items.isNotEmpty) {
      rows.add(Row(children: row2Items));
      rows.add(GapV(0.03));
    }

    // Row 3: Serving Time & Event
    List<Widget> row3Items = [];

    final servingTime = job.servingTime != null && job.servingTime!.isNotEmpty
        ? job.servingTime
        : null;

    if (servingTime != null) {
      row3Items.add(
        Expanded(
          child: _rowTxt(
            icon: AppImages.clock,
            title: 'Serving Time',
            desc: servingTime!,
          ),
        ),
      );
    }

    final event = job.event != null && job.event!.isNotEmpty ? job.event : null;

    if (event != null) {
      row3Items.add(
        Expanded(
          child: Align(
            alignment: row3Items.isEmpty ? Alignment.centerLeft : Alignment.center,
            child: _rowTxt(
              icon: AppImages.jobOpen,
              title: 'Event',
              desc: event!,
            ),
          ),
        ),
      );
    }

    if (row3Items.isNotEmpty) {
      rows.add(Row(children: row3Items));
      rows.add(GapV(0.03));
    }

    // Row 4: Joining Deadline & Job Category
    List<Widget> row4Items = [];

    String? deadline;
    if (job.joiningDeadlineDate != null) {
      try {
        // Format: 2026-02-19 -> 19 Feb 2026 or keep as is
        if (job.joiningDeadlineDate is DateTime) {
          final date = job.joiningDeadlineDate as DateTime;
          deadline = '${date.day}-${date.month}-${date.year}';
        } else {
          deadline = job.joiningDeadlineDate.toString();
        }
      } catch (e) {
        deadline = job.joiningDeadlineDate.toString();
      }
    }

    if (deadline != null && deadline.isNotEmpty) {
      row4Items.add(
        Expanded(
          child: _rowTxt(
            icon: AppImages.clock,
            title: 'Joining Deadline',
            desc: deadline,
          ),
        ),
      );
    }

    final category = job.jobCategory != null && job.jobCategory!.isNotEmpty
        ? job.jobCategory
        : null;

    if (category != null) {
      row4Items.add(
        Expanded(
          child: Align(
            alignment: row4Items.isEmpty ? Alignment.centerLeft : Alignment.center,
            child: _rowTxt(
              icon: AppImages.jobOpen,
              title: 'Category',
              desc: category!,
            ),
          ),
        ),
      );
    }

    if (row4Items.isNotEmpty) {
      rows.add(Row(children: row4Items));
    }

    // Remove last GapV if it exists
    if (rows.isNotEmpty && rows.last is GapV) {
      rows.removeLast();
    }

    return Column(children: rows);
  }

  // Helper widget for text sections
  Widget _buildTextSection(String title, String content, double height) {
    return Container(
      margin: EdgeInsets.only(top: height * 0.015),
      padding: EdgeInsets.symmetric(
        horizontal: hrScreenPad(context),
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(color: AppColor.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SixteenText(txt: title),
          GapV(0.01),
          FourteenText(txt: content, clr: AppColor.darkGray),
        ],
      ),
    );
  }

  // Helper widget for list sections
  Widget _buildListSection(String title, List<dynamic> items, double height) {
    if (items.isEmpty) return const SizedBox.shrink();

    return Container(
      margin: EdgeInsets.only(top: height * 0.015),
      padding: EdgeInsets.symmetric(
        horizontal: hrScreenPad(context),
        vertical: height * 0.015,
      ),
      decoration: BoxDecoration(color: AppColor.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SixteenText(txt: title),
          GapV(0.01),
          ...items.map((item) => Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  AppImages.checked,
                  height: 16,
                  color: AppColor.appBlueClr,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FourteenText(
                    txt: item.toString(),
                    clr: AppColor.darkGray,
                  ),
                ),
              ],
            ),
          )).toList(),
        ],
      ),
    );
  }

  Widget _rowTxt({
    required String icon,
    required String title,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.only(top:4.0),
          child: Image.asset(
            icon,
            height: (title == 'Openings' || title == 'Shift') ? 15 : 17,
          ),
        ),
        GapH(0.02),
        Flexible(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              SixteenText(txt: title),
              FourteenText(txt: desc, clr: AppColor.darkGray),
            ],
          ),
        ),
      ],
    );
  }
}

Widget renderHtmlContent(String? html, Color? color) {
  if (html == null || html.trim().isEmpty) {
    return FourteenText(txt: 'N/A', clr: AppColor.darkGray);
  }

  final cleaned = _cleanHtml(html);
  if (cleaned.isEmpty) {
    return FourteenText(txt: 'N/A', clr: AppColor.darkGray);
  }

  final liRegex = RegExp(r'<li>(.*?)<\/li>', dotAll: true);
  final matches = liRegex.allMatches(html);

  if (matches.isNotEmpty) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: matches.map((m) {
        final text = _cleanHtml(m.group(1)!);
        if (text.isEmpty) return const SizedBox();
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppImages.checked,
                height: 16,
                color: color ?? AppColor.appBlueClr,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FourteenText(
                  txt: text,
                  clr: AppColor.darkGray,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  return FourteenText(txt: cleaned, clr: AppColor.darkGray);
}

String _cleanHtml(String html) {
  if (html.isEmpty) return '';

  String text = html
      .replaceAll('&nbsp;', ' ')
      .replaceAll('&amp;', '&')
      .replaceAll('&lt;', '<')
      .replaceAll('&gt;', '>')
      .replaceAll('&quot;', '"')
      .replaceAll('&#39;', "'");

  text = text.replaceAll(RegExp(r'<[^>]*>', multiLine: true), '');

  text = text
      .replaceAll('\n', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();

  return text;
}