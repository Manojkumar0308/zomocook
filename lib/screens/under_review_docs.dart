import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';
import 'package:zomocook_user/bloc/web_settings/web_setting_cubit.dart';
import 'package:zomocook_user/components/all_txt.dart';
import 'package:zomocook_user/components/my_app_bar.dart';
import 'package:zomocook_user/components/my_button.dart';
import 'package:zomocook_user/routes/route_name.dart';
import 'package:zomocook_user/utils/app_color.dart';
import 'package:zomocook_user/utils/app_images.dart';
import 'package:zomocook_user/utils/dimension.dart';
import 'package:zomocook_user/utils/space.dart';
import 'package:zomocook_user/utils/svg_images.dart';
import 'package:zomocook_user/utils/utils.dart';

import '../data/dashboardCubit/dashboard_cubit.dart';
import '../data/helper/helper_cubit.dart';

class UnderReviewDocs extends StatefulWidget {
  const UnderReviewDocs({super.key, required this.message});
  final String message;

  @override
  State<UnderReviewDocs> createState() => _UnderReviewDocsState();
}

class _UnderReviewDocsState extends State<UnderReviewDocs> {
  @override
  void initState() {
    context.read<WebSettingCubit>().webSettings(context);
    debugPrint('message widget value:  ${widget.message}');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: MyAppBar(
        txt: 'Under Review',
        leadingWidget: SizedBox.shrink(),
        centerTitle: true,
      ),
      backgroundColor: AppColor.appBlueClr,
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: hrScreenPad(context)),
        margin: EdgeInsets.only(top: height * 0.02),
        decoration: BoxDecoration(
          color: AppColor.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(getResponsiveFontSize(context, 0.017)),
            topRight: Radius.circular(getResponsiveFontSize(context, 0.017)),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              AppImages.review,
              height: height * 0.3,
              width: width * 0.6,
            ),
            GapV(0.05),
            TwentyTwoText(
              align: TextAlign.center,
              txt: 'Documents Are Under Review',
              weight: FontWeight.w700,
            ),
            GapV(0.02),
            SixteenText(
              align: TextAlign.center,
              txt:
                  'Your documents are being reviewed. We appreciate your patience and will inform you once verification is complete.',
            ),
            GapV(0.08),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    context.push(RouteName.supportPage);
                  },
                  child: SixteenText(
                    txt: 'Help & Support',
                    weight: FontWeight.w700,
                  ),
                ),
                GapH(0.03),
                InkWell(
                  splashColor: Colors.red.withOpacity(0.1),
                  customBorder: CircleBorder(),
                  onTap: () {
                    context.read<HelperCubit>().makePhoneCall(
                      '+91${AppContact.phoneNo}',
                    );
                  },
                  child: _boxIcon(SvgImages.phone),
                ),
                GapH(0.02),
                InkWell(
                  splashColor: Colors.red.withOpacity(0.1),
                  customBorder: CircleBorder(),
                  onTap: () {
                    context.read<HelperCubit>().openWhatsApp(
                      phoneNumber: '+91${AppContact.phoneNo}',
                    );
                  },
                  child: _boxIcon(SvgImages.whatsapp),
                ),
              ],
            ),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          color: AppColor.white,
          padding: EdgeInsets.all(10),
          child: MyButton(
            name: 'Continue',
            click: () {
              if (widget.message.toLowerCase() == "complete") {
                context.go(RouteName.dashboard);
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  context.read<DashboardCubit>().updateTab(0);
                });
              } else {
                showPopup(
                  context,
                  Container(
                    child: Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Image.asset(
                            AppImages.review,
                            height: height * 0.25,

                          ),
                          TwelveText(
                            txt:
                                'You are in under review once your kyc status is complete you can able to proceed further features of this app.',
                            align: TextAlign.center,
                            weight: FontWeight.w600,
                          ),
                          SizedBox(height: 15,),
                          OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: AppColor.appRedClr,
                                  width: 1.5,
                                ),

                              ),
                              onPressed: (){
                            Navigator.pop(context);
                          }, child: FourteenText(txt: 'Close',clr: AppColor.appRedClr,weight: FontWeight.w600,))
                        ],
                      ),
                    ),
                  ),
                );
              }
            },
          ),
        ),
      ),
    );
  }

  Widget _boxIcon(String icon) {
    return Container(
      padding: EdgeInsets.all(10),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColor.lightBlue,
      ),
      child: SvgPicture.asset(icon, height: 25),
    );
  }
}
