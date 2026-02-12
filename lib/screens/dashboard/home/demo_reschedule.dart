import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/components/my_field.dart';
import 'package:zomocook_user/data/rescheduleDemo/reschedule_demo_cubit_bloc.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/utils.dart';

import '../../../bloc/reschedule/reschedule_cubit.dart';
import '../../../bloc/reschedule/reschedule_states.dart';
import '../../../bloc/reschedule_date_time/reschedule_date_time_cubit.dart';
import '../../../utils/helper.dart';
import '../../../widgets/custom_calender.dart';

class DemoReschedule extends StatefulWidget {
  const DemoReschedule({super.key, required this.demoData});
  final Map<String,dynamic> demoData;

  @override
  State<DemoReschedule> createState() => _DemoRescheduleState();
}

class _DemoRescheduleState extends State<DemoReschedule> {
  final controller = TextEditingController();

  @override
  void initState() {
    context.read<RescheduleDateTimeCubit>().resetDateTime();
    // Clear reason text field
    controller.clear();
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;




    return BlocConsumer<RescheduleCubit, RescheduleStates>(
        listener: (context, state) {
          print('👂 Listening cubit ${context.read<RescheduleCubit>().hashCode}');
          if (state is RescheduleSuccessStates) {

            WidgetsBinding.instance.addPostFrameCallback((_) {
              // Reset date/time cubit
              context.read<RescheduleDateTimeCubit>().resetDateTime();
              // Clear reason text field
              controller.clear();
              // Show success popup
              showPopup(context, PopLayout());
            });


          }
        },
      builder: (context,state) {
        final bool isLoading = state is RescheduleLoadingStates;

        return Scaffold(
          appBar: MyAppBar(txt: 'Reschedule Demo',centerTitle: true,isReschedule: true,),
          body: BlocBuilder<RescheduleDemoCubitBloc, RescheduleDemoCubitBlocState>(
            builder: (context, state) {
              final bloc = context.read<RescheduleDemoCubitBloc>();
              return SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      margin: EdgeInsets.only(top: height * 0.015),
                      padding: EdgeInsets.all(
                        getResponsiveFontSize(context, 0.015),
                      ),
                      decoration: BoxDecoration(color: AppColor.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SixteenText(txt: 'Current Demo Schedule'),
                          Row(
                            children: [
                              _iconTxt(AppImages.calendar, Helper.textFormatDateToReadable('${widget.demoData['date']}')),
                              GapH(0.05),
                              _iconTxt(AppImages.clock, widget.demoData['time']),
                            ],
                          ),
                        ],
                      ),
                    ),

                    GapV(0.02),
                    Container(
                      margin: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
                      padding: EdgeInsets.all(getResponsiveFontSize(context, 0.01)),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: AppColor.yellow.withValues(alpha: 0.5),
                          width: 1,
                        ),
                        borderRadius: BorderRadius.circular(
                          getResponsiveFontSize(context, 0.01),
                        ),
                        color: AppColor.yellow.withValues(alpha: 0.1),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(
                                Icons.info_outline,
                                size: 18,
                                color: AppColor.appRedClr,
                              ),
                              GapH(0.015),
                              Expanded(
                                child: SixteenText(
                                  txt: 'Important Note',
                                  clr: AppColor.appRedClr,
                                ),
                              ),
                            ],
                          ),
                          FourteenText(
                            txt:
                                'Reschedule requests must be submitted at least 24 hours before the scheduled demo, and repeated rescheduling may impact the status of your application.',
                            clr: AppColor.appRedClr,
                          ),
                        ],
                      ),
                    ),

                    Container(
                      margin: EdgeInsets.only(top: height * 0.015),
                      padding: EdgeInsets.all(
                        getResponsiveFontSize(context, 0.015),
                      ),
                      decoration: BoxDecoration(color: AppColor.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SixteenText(txt: 'Reason for Rescheduling (Optional)'),
                          GapV(0.01),
                          MyField(
                            controller: controller,
                            keyboardType: TextInputType.text,
                            hint: 'Enter Reason',
                            maxLines: 4,
                            filled: false,
                            brColor: AppColor.greyColor,
                          ),
                        ],
                      ),
                    ),
                    Container(
                      margin: EdgeInsets.only(top: height * 0.015),
                      padding: EdgeInsets.all(
                        getResponsiveFontSize(context, 0.015),
                      ),
                      decoration: BoxDecoration(color: AppColor.white),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SixteenText(txt: 'Select New Date & Time'),
                          GapV(0.01),
                          Container(
                            // margin: EdgeInsets.only(top: height * 0.015),
                            padding: EdgeInsets.all(
                              getResponsiveFontSize(context, 0.002),
                            ),
                            decoration: BoxDecoration(color: AppColor.white),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                BlocBuilder<
                                  RescheduleDateTimeCubit,
                                  RescheduleDateTimeState
                                >(
                                  builder: (context, state) {
                                    final cubit = context
                                        .read<RescheduleDateTimeCubit>();

                                    return Row(
                                      children: [
                                        /// DATE PICKER
                                        Expanded(
                                          child: _pickerBox(
                                            icon: Icons.calendar_today,
                                            text: state.selectedDate == null
                                                ? 'Select Date'
                                                : '${state.selectedDate!.day}-${state.selectedDate!.month}-${state.selectedDate!.year}',
                                            onTap: () {
                                              showDialog(
                                                context: context,
                                                builder: (_) => BlocProvider.value(
                                                  value: context
                                                      .read<
                                                        RescheduleDateTimeCubit
                                                      >(),
                                                  child: Dialog(
                                                    backgroundColor: AppColor.white,
                                                    shape: RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(16),
                                                    ),
                                                    child: Padding(
                                                      padding: const EdgeInsets.all(
                                                        16,
                                                      ),
                                                      child: CustomCalendarGrid(
                                                        initialMonth:
                                                            DateTime.now(),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),

                                        GapH(0.03),

                                        /// TIME PICKER
                                        Expanded(
                                          child: _pickerBox(
                                            icon: Icons.access_time,
                                            text:  state.selectedTime == null
                                                ? 'Select Time'
                                                : state.selectedTime!.format(context),
                                            onTap: () async{
                                              final TimeOfDay? pickedTime = await showTimePicker(
                                                context: context,
                                                initialTime: context
                                                    .read<RescheduleDateTimeCubit>()
                                                    .state
                                                    .selectedTime ??
                                                    TimeOfDay.now(),
                                                builder: (context, child) {
                                                  return MediaQuery(
                                                    data: MediaQuery.of(context).copyWith(
                                                      alwaysUse24HourFormat: false, // ✅ 12 hour format
                                                    ),
                                                    child: child!,
                                                  );
                                                },
                                              );

                                              if (pickedTime != null) {
                                                context.read<RescheduleDateTimeCubit>().setTime(pickedTime);
                                              }

                                            },
                                          ),
                                        ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),


                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: EdgeInsetsGeometry.only(
                left: hrScreenPad(context),
                right: hrScreenPad(context),
                bottom: height * 0.01,
                top: height*0.01
              ),

                  child: SizedBox(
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
                          :  MyButton(
                          name: 'Submit Reschedule Request',
                          click: () {
                            final dateTimeCubit = context
                                .read<RescheduleDateTimeCubit>();
                            final date = dateTimeCubit.state.selectedDate;
                            final time = dateTimeCubit.state.selectedTime;

                            if (date == null || time == null) {
                              Fluttertoast.showToast(
                                msg: 'Please select date and time',
                              );
                              return;
                            }


                            final formattedDate =
                                "${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}";


                            final formattedTime =
                                "${time.hour.toString().padLeft(2, '0')}:${time.minute.toString().padLeft(2, '0')}";
                            print(
                              'formatted date time is $formattedDate --- $formattedTime',
                            );

                            context.read<RescheduleCubit>().reschedule(
                              context,
                              widget.demoData['demo_id'],
                              formattedDate.toString(),
                              formattedTime.toString(),
                              controller.text,
                            );
                          },
                        ))



            ),
          ),
        );
      }
    );
  }

  Widget _iconTxt(String icon, String txt) {
    return Row(
      children: [
        Image.asset(icon, height: 15, color: AppColor.appBlueClr),
        GapH(0.02),
        FourteenText(txt: txt),
      ],
    );
  }

  Widget _pickerBox({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColor.greyColor),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: AppColor.appBlueClr),
            GapH(0.02),
            Expanded(
              child: SixteenText(
                txt: text,
                clr: text.contains('Select')
                    ? AppColor.greyColor
                    : AppColor.blackColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PopLayout extends StatelessWidget {
  const PopLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(15),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColor.lightGreen,
            ),
            child: Image.asset(
              AppImages.checked,
              height: 30,
              color: AppColor.green,
            ),
          ),
          GapV(0.02),
          EighteenText(txt: 'Request Submitted!', weight: FontWeight.w700),
          GapV(0.01),
          SixteenText(
            align: TextAlign.center,
            txt:
                ' Your reschedule request has been sent to Spice Garden. You will be notified once they confirm the new timing.',
          ),

          GapV(0.05),

          SizedBox(
            width: 200,
            child: MyButton(
              name: 'Ok',
              click: () {
                context.pop();
                context.pop();

              },
            ),
          ),
        ],
      ),
    );
  }
}
