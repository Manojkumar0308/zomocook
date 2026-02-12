import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/demo-list/model/demo_list_model.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';

import '../bloc/demo-list/demo_list_cubit.dart';
import '../bloc/demo-list/demo_list_states.dart';
import '../bloc/errors/error_States.dart';
import '../bloc/errors/error_cubit.dart';
import '../utils/helper.dart';
import '../widgets/common_error_view.dart';
import '../widgets/customText.dart';

class UpcomingComponent extends StatefulWidget {
  const UpcomingComponent({super.key, required this.isHomePage});
  final bool isHomePage;

  @override
  State<UpcomingComponent> createState() => _UpcomingComponentState();
}

class _UpcomingComponentState extends State<UpcomingComponent> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<DemoListCubit>().demoList(context: context);
    });
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return BlocBuilder<DemoListCubit, DemoListStates>(
      builder: (context, state) {
        final bool isLoading = state is DemoListLoadingState;

        List<DemoListData> demoList = [];
        if (state is DemoListSuccessState) {
          demoList = state.demoListModel.data ?? [];
        } else {
          if (state is DemoListLoadingState) {
            demoList = List.generate(
              widget.isHomePage ? 2 : 10,
              (_) => DemoListData(),
            );
          }
        }
        if (widget.isHomePage && demoList.length > 2) {
          demoList = demoList.take(2).toList();
        }

        if (state is DemoListSuccessState &&
            state.demoListModel.data!.isEmpty) {
          return widget.isHomePage
              ? Center(
                  child: SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: CustomText(
                        text: 'No Demos are available.',
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                )
              : SizedBox(
                  height: height * 0.7,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset('assets/images/err_image.png', height: 120),
                        const SizedBox(height: 16),
                        const FourteenText(
                          txt: 'No demo list found',
                          weight: FontWeight.w600,
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () {
                            context.read<DemoListCubit>().demoList(
                              context: context,
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 2,
                            ),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              CustomText(
                                text: 'Retry',
                                fontSize: 15,
                                fontWeight: FontWeight.w600,
                                color: AppColor.appRedClr,
                              ),
                              SizedBox(width: 2),
                              Icon(
                                Icons.refresh,
                                color: AppColor.appRedClr,
                                size: 16,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
        }
        // final demo = state is DemoListSuccessState?state.demoListModel.data:List.generate(isHomePage?2:10, (index) => DemoListData());
        if (state is DemoListInitialState) {
          context.read<DemoListCubit>().demoList(context: context);
        }
        final errorState = context.read<ErrorCubit>().state;

        String errorMsg = "Something went wrong";
        if (errorState is ErrorUpdated) {
          errorMsg = errorState.message;
        }
        if (state is DemoListErrorState) {
          return SizedBox(
            height: MediaQuery.of(context).size.height * 0.7,
            child: Center(
              child: CommonErrorView(
                message: errorMsg,
                onRetry: () {
                  context.read<DemoListCubit>().demoList(context: context);
                },
              ),
            ),
          );
        }
        return Skeletonizer(
          enableSwitchAnimation: isLoading,
          enabled: isLoading,
          child: ListView.builder(
            itemCount: demoList.length,
            shrinkWrap: true,
            physics: NeverScrollableScrollPhysics(),
            itemBuilder: (context, index) {
              final demo = demoList[index];

              return Padding(
                padding: EdgeInsets.only(bottom: height * 0.01),
                child: Container(
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        blurRadius: 8,
                        color: AppColor.fieldBgClr,
                        offset: Offset(0, 0),
                        spreadRadius: 2,
                      ),
                    ],
                    borderRadius: BorderRadius.circular(
                      getResponsiveFontSize(context, 0.01),
                    ),
                  ),

                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(
                      getResponsiveFontSize(context, 0.01),
                    ),

                    child: InkWell(
                      borderRadius: BorderRadius.circular(
                        getResponsiveFontSize(context, 0.01),
                      ),
                      splashColor: AppColor.appRedClr.withValues(alpha: 0.1),
                      highlightColor: Colors.transparent,
                      onTap: () {
                        context.push(
                          RouteName.upcomingDemoSchedule,
                          extra: demo.id.toString(),
                        );
                      },

                      child: Ink(
                        decoration: BoxDecoration(
                          color: AppColor.white,
                          border: Border(
                            left: index % 2 == 0
                                ? BorderSide(color: AppColor.appRedClr)
                                : BorderSide.none,
                            right: index % 2 != 0
                                ? BorderSide(color: AppColor.appRedClr)
                                : BorderSide.none,
                          ),
                          borderRadius: BorderRadius.circular(
                            getResponsiveFontSize(context, 0.01),
                          ),
                        ),

                        padding: EdgeInsets.all(
                          getResponsiveFontSize(context, 0.01),
                        ),

                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              // padding: EdgeInsets.all(getResponsiveFontSize(context, .005)),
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
                                child: CachedNetworkImage(
                                  imageUrl: demo.image ?? '',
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

                            GapH(0.02),

                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: SixteenText(
                                          txt: '${demo.jobTitle}',
                                        ),
                                      ),

                                      GapH(0.005),

                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: width * 0.02,
                                          vertical: height * 0.002,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            100,
                                          ),
                                          color: AppColor.lightRedBg,
                                        ),
                                        child: FourteenText(txt: 'View'),
                                      ),
                                    ],
                                  ),
                                  FourteenText(
                                    txt: '${demo.positionName}',
                                    clr: AppColor.darkGray,
                                  ),

                                  Row(
                                    children: [
                                      Icon(
                                        Icons.access_time,
                                        color: AppColor.greyColor,
                                        size: getResponsiveFontSize(
                                          context,
                                          0.012,
                                        ),
                                      ),
                                      GapH(0.01),
                                      TwelveText(
                                        txt:
                                            '${Helper.formatYyyyMmDdToDdMmYyyy(demo.demoDate)} ${demo.demoTime}',
                                        clr: AppColor.greyColor,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
