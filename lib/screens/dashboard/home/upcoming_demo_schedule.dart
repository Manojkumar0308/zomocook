import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:zomocook_user/bloc/demo_detail/demo_detail_cubit.dart';
import 'package:zomocook_user/bloc/demo_detail/demo_detail_states.dart';
import 'package:zomocook_user/bloc/errors/error_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/svg_images.dart';

import '../../../bloc/demo_detail/demo_detail_model.dart';
import '../../../bloc/errors/error_States.dart';
import '../../../bloc/reschedule/reschedule_cubit.dart';
import '../../../bloc/reschedule/reschedule_states.dart';
import '../../../utils/helper.dart';
import '../../../utils/utils.dart';
import '../../../widgets/common_error_view.dart';

class UpcomingDemoSchedule extends StatefulWidget {
  const UpcomingDemoSchedule({super.key, required this.demoId});
  final String demoId;

  @override
  State<UpcomingDemoSchedule> createState() => _UpcomingDemoScheduleState();
}

class _UpcomingDemoScheduleState extends State<UpcomingDemoSchedule> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<DemoDetailCubit>()
          .demoDetail(context, widget.demoId);
    });
  }
  @override
  Widget build(BuildContext context) {
    final instru = [
      "Arrive 15 minutes early",
      "Wear clean chef uniform and maintain hygiene",
      "Bring your knife set or basic tools",
      "Keep workstation clean and follow safety rules",
    ];

    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      onRefresh: ()async {
        context.read<DemoDetailCubit>().demoDetail(context,widget.demoId);
      },
      child: BlocBuilder<DemoDetailCubit,DemoDetailStates>(
        builder: (context,state) {
          final bool isLoading = state is DemoDetailLoadingState;
          final errorState = context.read<ErrorCubit>().state;

          String errorMsg = "Something went wrong";
          if (errorState is ErrorUpdated) {
            errorMsg = errorState.message;
          }

          DemoDetailModel? model;
          if (state is DemoDetailSuccessState) {
            model = state.demoDetailModel;
          }
          if(state is DemoDetailErrorState){
            return SizedBox(
              height: MediaQuery.of(context).size.height*0.7,
              child: Center(
                child: CommonErrorView(
                  message:errorMsg,
                  onRetry: () {
                    context.read<DemoDetailCubit>().demoDetail(context,widget.demoId);
                  },
                ),
              ),
            );}
          return Scaffold(
            appBar: MyAppBar(txt: 'Demo Schedule',centerTitle: true,isDemoSchedule: true,),
            body: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: height * 0.02),
                child:


                     Skeletonizer(
                      enableSwitchAnimation: isLoading,
                      enabled: isLoading,
                      child: SafeArea(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                                            
                          ( model?.data?.isDemoAccepted=="Yes"||model?.data?.isDemoAccepted=="yes")? Skeleton.leaf(
                              child: Container(

                                margin: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
                                padding: EdgeInsets.all(getResponsiveFontSize(context, 0.01)),
                                decoration: BoxDecoration(
                                  border: Border.all(color: AppColor.green, width: 1),
                                  borderRadius: BorderRadius.circular(getResponsiveFontSize(context, 0.01)),
                                  color: AppColor.lightGreen,
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          AppImages.checked,
                                          height: 18,
                                          color: AppColor.green,
                                        ),
                                        GapH(0.015),
                                        Expanded(
                                          child: SixteenText(
                                            txt: 'Demo Confirmed',
                                            clr: AppColor.green,
                                          ),
                                        ),
                                      ],
                                    ),
                                    FourteenText(
                                      txt:
                                          'Your demo has been scheduled. Please arrive on time.',
                                      clr: AppColor.green,
                                    ),
                                  ],
                                ),
                              ),
                            ):SizedBox.shrink(),
                            Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(top: height * 0.015),
                              padding: EdgeInsets.all(getResponsiveFontSize(context, 0.015)),
                              decoration: BoxDecoration(color: AppColor.white),
                              child: Row(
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
                                      child: GestureDetector(
                                        onTap: (){
                                          openImageInBrowser( model?.data?.image??'');
                                        },
                                        child: CachedNetworkImage(
                                          imageUrl: model?.data?.image??'',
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
                                  ), SizedBox(width: 5,),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      SixteenText(txt: '${model?.data?.jobTitle}'),
                                      FourteenText(
                                        txt:
                                            '${model?.data?.positionName}',
                                        clr: AppColor.darkGray,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                                            
                            Container(
                              margin: EdgeInsets.only(top: height * 0.015),
                              padding: EdgeInsets.all(getResponsiveFontSize(context, 0.015)),
                              decoration: BoxDecoration(color: AppColor.white),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SixteenText(txt: 'Demo Details'),
                                  GapV(0.02),
                                  _iconTxt(
                                    color: AppColor.lightRedBg,
                                    icon: AppImages.calendar,
                                    title: 'Date',
                                    desc: Helper.textFormatDateToReadable(model?.data?.demoDate.toString()),
                                  ),
                                  GapV(0.015),
                                  GapV(0.015),
                                  _iconTxt(
                                    color: AppColor.lightBlue,
                                    icon: AppImages.clock,
                                    title: 'Time',
                                    desc: '${model?.data?.demoTime}',
                                  ),
                                  GapV(0.015),
                                  _iconTxt(
                                    color: AppColor.lightGreen,
                                    icon: AppImages.location,
                                    title: 'Location',
                                    desc:
                                        '${model?.data?.contactAddress}',
                                  ),
                                ],
                              ),
                            ),
                                            
                            Container(
                              margin: EdgeInsets.only(top: height * 0.015),
                              padding: EdgeInsets.all(getResponsiveFontSize(context, 0.015)),
                              decoration: BoxDecoration(color: AppColor.white),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SixteenText(txt: 'Contact Details'),
                                  GapV(0.02),
                                  _contactIconTxt(SvgImages.user, '${model?.data?.contactName}'),
                                  GapV(0.015),
                                  _contactIconTxt(SvgImages.phone, '+91${model?.data?.contactPhoneNo}'),
                                ],
                              ),
                            ),
                                            
                            Container(
                              margin: EdgeInsets.only(top: height * 0.015),
                              padding: EdgeInsets.all(getResponsiveFontSize(context, 0.015)),
                              decoration: BoxDecoration(color: AppColor.white),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SixteenText(txt: 'Important Instructions'),
                                  GapV(0.02),
                                            
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics: NeverScrollableScrollPhysics(),
                                    itemCount: instru.length,
                                    itemBuilder: (context, index) {
                                      return Row(
                                        children: [
                                          Image.asset(
                                            AppImages.checked,
                                            height: 18,
                                            color: AppColor.green,
                                          ),
                                          GapH(0.03),
                                          Expanded(
                                            child: SixteenText(
                                              txt: instru[index],
                                              clr: AppColor.darkGray,
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                                            
                            GapV(0.015),
                                            
                            Skeleton.leaf(
                              child: Container(
                                margin: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
                                padding: EdgeInsets.all(getResponsiveFontSize(context, 0.01)),
                                decoration: BoxDecoration(
                                  border: Border.all(
                                    color: AppColor.appBlueClr.withValues(alpha: 0.5),
                                    width: 1,
                                  ),
                                  borderRadius: BorderRadius.circular(getResponsiveFontSize(context, 0.01)),
                                  color: AppColor.lightBlue.withValues(alpha: 0.1),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Icon(
                                          Icons.info_outline,
                                          size: 18,
                                          color: AppColor.appBlueClr,
                                        ),
                                        GapH(0.015),
                                        Expanded(
                                          child: SixteenText(
                                            txt: 'Need to reschedule?',
                                            clr: AppColor.appBlueClr,
                                          ),
                                        ),
                                      ],
                                    ),
                                    FourteenText(
                                      txt:
                                          'If you are unable to attend the demo at the scheduled time, please request a reschedule at least 24 hours in advance.',
                                      clr: AppColor.appBlueClr,
                                    ),
                                            
                                    GapV(0.01),
                                    InkWell(
                                      borderRadius: BorderRadius.circular(5),
                                      onTap: () {
                                        context.push(RouteName.demoReschedule);
                                      },
                                      child: Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: width * 0.02,
                                          vertical: height * 0.002,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(5),
                                          color: AppColor.appBlueClr.withValues(alpha: 0.8),
                                        ),
                                        child: SixteenText(
                                          txt: 'Request Reschedule',
                                          clr: AppColor.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            ( model?.data?.isDemoAccepted=="Yes"|| model?.data?.isDemoAccepted=="yes")? SizedBox(height: 30,):SizedBox.shrink()
                          ],
                        ),
                      )
                    )

                ),
              ),


            bottomNavigationBar: (( model?.data?.isDemoAccepted=="Yes"|| model?.data?.isDemoAccepted=="yes") || isLoading==true)?SizedBox.shrink(): SafeArea(
              child: Padding(
                padding: EdgeInsets.only(
                  left: hrScreenPad(context),
                  right: hrScreenPad(context),
                  bottom: height * 0.01,
                  top: height * 0.01,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: MyButton(
                        name: 'Reschedule',
                        click: () {
                          context.push(RouteName.demoReschedule,extra:{
                            "demo_id":widget.demoId,
                            "date":model?.data?.demoDate,
                            "time":model?.data?.demoTime,
                          });
                        },
                      ),
                    ),
                    GapH(0.02),
                    Expanded(
                      child:  BlocConsumer<RescheduleCubit, RescheduleStates>(
                          listener: (context, state) {
                            if (state is RescheduleSuccessStates) {
                              WidgetsBinding.instance.addPostFrameCallback((_) {
                                Fluttertoast.showToast(
                                  msg: 'Your confirmation submitted successfully',
                                  gravity: ToastGravity.BOTTOM,
                                  toastLength: Toast.LENGTH_SHORT,
                                );
                              });

                            }
                          },
                          builder: (context,state) {
                            final bool isLoading = state is RescheduleLoadingStates;

                          return SizedBox(
                              height: 48, // 🔥 same as button height
                              child: isLoading
                                  ? Center(
                                child: SizedBox(
                                  height: 24,
                                  width: 24,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 3,
                                    color: AppColor.appRedClr,
                                  ),
                                ),
                              )
                                  : MyButton(
                            name: 'Confirm',
                            click: () {
                              context.read<RescheduleCubit>().acceptDemo(context, widget.demoId);
                            },
                            bgColor: AppColor.appBlueClr,
                          ));
                        }
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }
      ),
    );
  }

  Widget _contactIconTxt(String assetName, String txt) {
    return Row(
      children: [
        SvgPicture.asset(
          assetName,
          height: 22,
          colorFilter: ColorFilter.mode(AppColor.greyColor, BlendMode.srcIn),
        ),
        GapH(0.02),
        Expanded(child: SixteenText(txt: txt)),
      ],
    );
  }

  Widget _iconTxt({
    required Color color,
    required String icon,
    required String title,
    required String desc,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Image.asset(
            icon,
            color: title == 'Date'
                ? AppColor.appRedClr
                : title == 'Time'
                ? AppColor.appBlueClr
                : AppColor.green,
            height: 20,
          ),
        ),

        GapH(0.03),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
